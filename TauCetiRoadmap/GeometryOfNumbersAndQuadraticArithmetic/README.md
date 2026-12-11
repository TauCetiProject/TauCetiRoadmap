# Roadmap: geometry of numbers, quadratic forms and homogeneous arithmetic

**Summary.** A lattice in a real inner-product space is a discrete subgroup that spans the space. The geometry of numbers relates its points to volumes and convex bodies. The arithmetic of quadratic forms asks which values an integral quadratic form takes on a lattice, how often, and when two forms are equivalent over the integers. This roadmap develops both, as tools for arithmetic statistics, Diophantine approximation and effective number theory. Its integral quadratic and hermitian lattices live over a Dedekind domain, not only over `ℤ`, and over a number field quadratic lattices come with their genera and proper spinor genera. A quadratic lattice is given by its quadratic map, and its bilinear form is never silently divided by two.

The best-known theorems concern values of quadratic forms at integer points. Margulis's theorem, formerly the Oppenheim conjecture, says that if q is a real nondegenerate indefinite quadratic form in n ≥ 3 variables that is not proportional to a form with rational coefficients, then q(ℤⁿ) is dense in ℝ. Its proof runs through Ratner's orbit-closure theorem for unipotent flows on the quotient of a connected linear semisimple real Lie group by a lattice, which the roadmap also proves. The second is Duke's theorem on integer points on spheres. As n tends to infinity through the positive square-free integers not congruent to 7 modulo 8, the points v/√n with v ∈ ℤ³ and ‖v‖² = n become equidistributed on the unit sphere for the normalized rotation-invariant measure. Its proof uses Siegel's ineffective lower bound for the number of representations of n as a sum of three squares.

The arithmetic layers count. Over a finite field with q² elements and the involution x ↦ x^q, an exact product formula gives the number of injective isometries from an n-dimensional hermitian space into a nondegenerate m-dimensional one, for m ≥ n; it depends on the dimension of the radical of the smaller space. Over a totally real number field, a genus of integral lattices on a totally positive quadratic space has finitely many classes. Its proper mass, the sum over the proper classes of the reciprocals of the orders of their proper integral stabilizers, equals a quotient of adelic volumes under explicitly fixed Haar measures.

The last part is Schlichting's hermitian K-theory of exact categories. Its central theorem is hermitian delooping: for an idempotent-complete exact category E with a strong exact duality, the Grothendieck–Witt space of E is equivalent to the loop space of the Grothendieck–Witt space of its hermitian suspension, with no assumption that 2 is invertible. The higher Grothendieck–Witt groups of `ℤ` are outside this roadmap, left to a second part built on its last layer.

The roadmap builds on Mathlib's lattices and Minkowski's first theorem, and on Tau Ceti's integral lattices over `ℤ`, theta series and exact categories. SuccessiveMinima provides the calculus of successive minima and the lower half of Minkowski's second theorem. ProbabilisticAndMetricNumberTheory contributes the Howe–Moore theorem and Mahler's compactness criterion. GeneralAlgebraicKTheory supplies the ordinary algebraic K-theory on which the hermitian theory builds. OrthogonalTamagawaAndLatticeMass, in turn, takes the orthogonal Tamagawa number and the mass formula for maximal lattices from this roadmap.

There are seven layers, numbered 0 to 6, and Layer 2a between Layers 2 and 3. Layer 0 computes covolumes: if a lattice Δ meets a subspace W in a lattice spanning W, the projection of Δ to the orthogonal complement of W has covolume covol(Δ)/covol(Δ ∩ W). Layer 1 identifies the squared-norm successive minima of a positive definite integral lattice with the squares of the Euclidean successive minima of its real model. Layer 2 builds the integral lattices with their local normal forms and genera. Layer 2a proves Landherr's theorem: two hermitian spaces over a quadratic extension of number fields are isometric exactly when they are isometric at every place, and a family of local hermitian spaces of one dimension, almost all of trivial determinant class, consists of the localizations of a global space exactly when a product formula holds. Layer 3 does the counting, from local densities and Siegel polynomials to the mass of a genus. Layer 4 holds the dynamics and the theorems of Margulis and Duke. It also treats transference, critical lattices of star bodies and Siegel's mean value theorem. Layer 5 proves that if `b₀, …, b_(n−1)` is an LLL-reduced basis, with Lovász parameter 3/4 and n ≥ 1, then `‖b₀‖² ≤ 2^(n−1) ‖x‖²` for every nonzero x in the lattice it spans. Layer 6 is the hermitian K-theory; it also extends Arf's classification of nonsingular quadratic forms from `𝔽₂` to every finite field of characteristic two.

## How to read the build

Layer 0 consumes Tau Ceti's reciprocal dual covolume `ZLattice.covolume_dual` and proves the projection and primitive-intersection identities and the adapted bases behind them. Layer 1 proves the elementary volume bounds used by the counts of Layer 4 and compares SuccessiveMinima's real minima with Tau Ceti's squared-norm minima. Layer 2 sets up integral quadratic and hermitian lattices over Dedekind domains with their local theory and their genera, and the comparisons that connect them to the field theory and to the `ℤ`-lattices of Tau Ceti. Layer 2a applies GlobalQuadraticForms' isometry theorem to the trace forms `x ↦ h(x, x)` of hermitian forms over a quadratic extension of number fields and, with §2.9, proves Landherr's theorem and its consequences. Layer 3 counts: finite-field representation numbers, local densities and Siegel polynomials, stabilizers, classes, mass, theta coefficients. Layer 4 is the analytic and dynamical side: the homogeneous-dynamics theorems and their two arithmetic applications, transference, star bodies and critical lattices, Siegel's mean value theorem, lattices from codes. Layer 5 develops LLL-reduced bases and their short-vector approximation bound. Layer 6 is hermitian K-theory of exact categories, beginning with the ordinary K-theoretic inputs it needs. Its implementable targets exclude the motivic/étale comparison, arithmetic K inputs and higher integer GW tables named in *Scope and ownership* as outside this roadmap. Within Layer 2, build 2.2 and 2.7 before the field comparisons and the dual-quotient invariants, 2.9.2 and 2.9.3a and 2.12.1–2.12.4 before 2.7.4–2.7.7, which use the determinant class, the Witt decomposition and the local classification of hermitian spaces, and 2.7.4–2.7.6 and 2.9.3a and 2.12.1 before 2.4.7 and 2.4.8. Within Layer 3, build the primitive/saturation counts and the 3.2.5 finite weights before the 3.2.4 polynomial, then the spherical Fourier comparison before its functional equation, and the orders `finiteOrthogonalOrder` of 3.3 before 3.2.9. The 3.4 theta series is Tau Ceti's `ZLattice.thetaSeries` of the real model and does not depend on Layer 4. Within 4.2, build the finite Poisson samples with their restriction and independence statements before the maximal inequality that samples from them. Within Layer 6, build 6.1a–b and 6.8a before their derived consumers, §6.8's Wall forms, Arf invariant and formations before the integral L-theory of 6.10a, 6.6a filtering quotients before the cone suspension, and 6.10.6 multiplicative suppliers before the 6.10.5 conditional stable comparison; the degree-zero presentations and formation comparison feed the exact and stable comparisons. Each target's `*Needs:*` line names its inputs by subsection number or supplier, and every definition ends with its checks.

## Conventions

**Lattices and volumes.** A lattice is a `Submodule ℤ E` with `DiscreteTopology` and `IsZLattice ℝ`; a lattice of lower rank is moved into its real span before any volume is taken. Euclidean volume targets use the canonical volume of the space in question (`volume` on a finite-dimensional real inner-product space), with volume `1` in dimension zero. The supplied Minkowski theorems instead take any explicit additive Haar measure μ on a finite-dimensional real normed space and use μ for both the body measure and `ZLattice.covolume L μ`. Gram matrices use Mathlib's convention that the inner product is conjugate-linear in the first argument. An oriented determinant is never used as a covolume.

**Convex bodies and minima.** A body is a `ConvexBody E` with `0` in its interior; central symmetry is a separate hypothesis, assumed only where stated. The gauge is Mathlib's `gauge`. The successive minima are Tau Ceti's `ZLattice.successiveMin L K i`, which SuccessiveMinima 1.1 identifies with its foundational definition: real numbers indexed by `i : Fin d`, `d = dim E`, with `i` meaning the `(i+1)`-st minimum; there is no minimum in dimension zero. The polar of a box is a weighted cross-polytope.

**Integral lattices.** Over a Dedekind domain `R` with fraction field `K`, an integral quadratic lattice is a `Submodule R V` with `Submodule.IsFullLattice K` and a quadratic map `q : V → K` with `q(L) ⊆ R`; it is projective and may be non-free, and no basis is stored. The quadratic map is primary: the polar pairing `B(x,y) = q(x+y) − q(x) − q(y)` is never divided by two silently, and whenever a symmetric bilinear lattice is compared with a quadratic one the convention `q(x) = B(x,x)/2` is written out, with the resulting factor `2^{−n}` in determinants and the sign `(−1)^{n(n−1)/2}` in signed discriminants. Localisation at a prime and completion at a prime are different operations. Rational isometry, integral isometry, genus and proper spinor genus are four different relations with four different types.

**Local fields.** At a nonarchimedean place `q` denotes the residue cardinality of the base field; an unramified quadratic extension has residue field of size `q²`. Representation counts count all form-preserving maps; embedding counts count injective ones. Haar measure on lattice coordinates gives the integral coordinate lattice volume `1`. Layer 2a, on hermitian forms over a quadratic extension `E/K` of number fields, states its conventions at its head; there "at every place" includes the complex places.

**Mass.** The mass of a genus is the sum of the reciprocals of the orders of the finite integral isometry groups over the classes of the genus; the proper mass uses proper classes and `SO`. The two are related by an index comparison that is a theorem, not a convention.

**Reduction.** LLL-reduced bases use the Lovász parameter `δ = 3/4` and the size parameter `η = 1/2`, so `|μ_{ij}| ≤ 1/2` for `j < i`.

**Dynamics.** Homogeneous spaces are `G/Γ` for a connected real matrix Lie group `G` and a lattice `Γ`, with the invariant probability measure; mixing, ergodicity, nondivergence, orbit closures, measure classification and equidistribution are separate statements.

**Exact categories and dualities.** An exact category is a Tau Ceti `ExactStructure` on a preadditive category with a zero object and biproducts. A strong duality is Tau Ceti's `IsInvolutiveDual` together with exactness of the duality functor. Symmetric spaces have a pairing isomorphism; a Lagrangian is an admissible inflation whose quotient is the dual of the subobject; hyperbolic spaces and the diagonal Lagrangian use biproducts and never divide by two. Invertibility of `2` is a hypothesis of the individual targets that need it and nothing else.

## Headline signatures

`Suggested.lean` states the following headline milestones against Mathlib and Tau Ceti:

- Layer 0: `covolume_projection` (§0.3.1) and `primitive_orthogonal_covolume` (§0.3.3).
- Layer 1: `sqSuccessiveMin_eq_sq_successiveMin` (§1.2.14), with the definition
  `euclideanUnitBall`; its squared-norm minima are Tau Ceti's
  `TauCeti.IntegralLattice.successiveMinimum` and its real model is Tau Ceti's
  `TauCeti.IntegralLattice.realModel`.
- Layers 2–3: `atomic_normal_form` (§2.6.11) and `finite_hermitian_isometry_formula`
  (§3.1.3).
- Layer 4: `dani_margulis_nondivergence` (§4.2.3),
  `ratner_orbit_closure`, `ratner_measure_classification`, and `ratner_equidistribution`
  (§§4.2.4–4.2.6), `oppenheim_values` (§4.3.1), `duke_sphere_equidistribution` (§4.3.2),
  `three_square_hurwitz` and `siegel_three_square_lower_bound` (§4.3),
  `euclidean_dual_transference_upper` (§4.4.13) and `covering_dual_transference` (§4.4.14), with
  Layer 1's `euclideanUnitBall` and the definition `latticeCoveringRadius` (§4.4.2),
  `critical_lattice_exists` (§4.5.9), both `siegel_mean_value` and
  `siegel_mean_value_nonneg` (§4.6.1). The successive minima in §§4.4.13 and 4.4.14 are Tau
  Ceti's `ZLattice.successiveMin`. Henk's and Davenport's counts (§4.1), Howe–Moore and Moore
  ergodicity (§§4.2.1–4.2.2) and Mahler's criterion (§4.5.8) are cited from
  SieveMethodsAndPrimePatterns and ProbabilisticAndMetricNumberTheory and are not restated.
- Layer 5: `lll_short_vector_factor` (§5.1.4), with the Gram–Schmidt predicate `IsLLLReduced`.
- Layer 6: the Arf theorems over a finite field of characteristic two,
  `finiteArfInvariant_eq_zero_iff_exists_lagrangian` and
  `quadraticMap_equivalent_iff_finiteArfInvariant` (§6.8), with the definition
  `finiteArfInvariant`; their `𝔽₂` instances are GeometricTopology Layer 4.3.1's
  finite quadratic Arf algebra (gap:finite-quadratic-arf).

The source locators and Checks are in the numbered targets below. The upper half of Minkowski's
second theorem is Tau Ceti's `ZLattice.prod_successiveMin_mul_measure_le_two_pow_mul_covolume` and
is not restated. The Lean file imports no roadmap module. The Cho–Yamauchi formula
(§3.2.6) requires the local-field density and integral-overlattice constructions of §§2.7 and
3.2. The proper mass identity (§3.3.4), orthogonal Tamagawa number and maximal-lattice mass
formula (§3.3) require the number-ring genus, adelic quotient measures and smooth stabilizer
models. Hermitian delooping (§6.7.19), derived localization (§6.9), periodicity and finite-field
comparisons (§6.10), and integral L-theory (§§6.10a–6.11) require the hermitian Q/GW,
suspension, spectrum and Poincaré constructions of Layer 6. The Wall form and formation groups
of §6.8 with their calculations are specified with the integral L-theory they feed. Their statements are
specified in the README; the module docstring identifies the objects absent at the pins.

## Layer 0: Lattices, Gram determinants and covolumes

This layer is the calculus of covolumes of discrete full ℤ-submodules of a real inner-product space `E`. Everything is stated intrinsically: a lattice of lower rank is first moved into its real span, which carries the inherited inner product and its own Lebesgue measure, and every volume is the canonical Euclidean volume of the space in which it is taken, with volume one in dimension zero. The Gram–Hadamard inequality, in the hermitian generality needed by Couveignes’ counting argument, is SuccessiveMinima 0.1. The layer consumes Tau Ceti's reciprocal inner-dual covolume `ZLattice.covolume_dual` (ThetaSeries §2C); it establishes the covolume of an orthogonal projection and the equality of the covolumes of the two primitive intersections `Δ ∩ W` and `Δ ∩ W^⊥` of a self-dual lattice. The adapted-basis lemmas of 0.2 are the integral linear algebra these identities need (Smith normal form for a saturated sublattice, the projected basis, biorthogonal families) and are reusable on their own.

### 0.2 Adapted integral bases, projections and biorthogonal families

E is a finite-dimensional real normed inner-product space. All subspaces carry the inherited inner product; all volumes are their canonical intrinsic Euclidean volumes, including volume one in dimension zero.

For 0.2.1, 0.2.6: Δ is a discrete full Z-submodule of E. W is a real subspace. L is the comap of Δ along W→E; `span_R(L)=W`, written intrinsically as `span_R(L in W)=top`. P is the image of Δ under orthogonal projection E→W-perp.
For 0.2.7: E is a finite-dimensional real normed inner-product space, L a discrete full Z-submodule, and `d=dim_R E`. Reuse IsZLattice and Basis.

Prove `saturated_adapted_basis` (0.2.1): With E, Δ, W and L as in the hypotheses, there exist natural numbers r,s, an integral basis b of Δ indexed by Fin r disjoint-union Fin s, and an integral basis c of L indexed by Fin r, such that `b(inl i)=c_i` in E for every i. Consequently r=dim W, s=dim W-perp and r+s=dim E; no orthogonality of the integral complement is asserted.

(Source: Horesh–Karasik2023, Proposition B.4, published p.1290, basis-completion step.)
*Needs:* Mathlib `Submodule.exists_smith_normal_form_of_le`, `instModuleFinite_of_discrete_submodule`, `instModuleFree_of_discrete_submodule`, `ZLattice.comap_discreteTopology`, `Module.Basis.isUnitSMul`, `Module.Basis.ofZLatticeBasis`, `Submodule.finrank_add_finrank_orthogonal`, `Module.finrank_eq_card_basis`.
**Checks.**

- Columns (1,1),(0,1) form an integral basis: determinant 1.
- No matrix with first column (2,0) and an integral second column has determinant ±1.
- The zero lattice in zero-dimensional Euclidean space admits the empty integral basis.

Prove `projected_adapted_basis` (0.2.2): let b be an integral basis of a full lattice Δ indexed by Fin r disjoint-union Fin s, c a real basis of W indexed by Fin r, and `b(inl i)=c_i` in E. Then the vectors `q_j=π(b(inr j))`, with π:E→W-perp orthogonal projection, form a real basis q of W-perp, and their integral span is exactly P=π(Δ). In particular P is discrete and full in W-perp; these properties are conclusions.
Δ is a discrete full lattice, b and c are the displayed actual bases, and the first block equality is assumed; no image discreteness, rational coordinate matrix or orthogonal integral splitting is assumed.
(Source: Horesh–Karasik2023, Proposition B.4, published p.1290, projected last block; Appendix introduction pp.1284–1285.)
*Needs:* Mathlib `Module.Basis.ofZLatticeBasis`, `Submodule.ker_orthogonalProjectionOnto`, `Submodule.isCompl_orthogonal`, `ZSpan.discreteTopology_pi_basisFun`, `instIsZLatticeRealSpan`, `Module.Basis.restrictScalars`.
**Checks.**

- Projecting e₂ orthogonally off R(1,1) gives (−1/2,1/2), not (−1,1).
- Projection off the full ambient space sends every integral submodule to the zero submodule of the zero-dimensional complement.
- The projection of Z² off the diagonal is exactly the integral span of the projected e₂.

Prove `gram_det_adapted_projection` (0.2.3): let b be a real basis of E indexed by Fin r disjoint-union Fin s and c a real basis of W indexed by Fin r, with `b(inl i)=c_i` in E. Then det Gram(b)=det Gram(c)·det Gram(j↦π(b(inr j))), where π:E→W-perp and each Gram matrix uses the intrinsic real inner product.
The first block spans W and is a basis of W; r or s may be zero.
(Source: Horesh–Karasik2023, Proposition B.4, published p.1290, block-triangular determinant proof.)
*Needs:* Mathlib `stdOrthonormalBasis`, `Module.Basis.prod`, `Submodule.prodEquivOfIsCompl`, `Submodule.isCompl_orthogonal`, `Matrix.det_fromBlocks_zero₂₁`, Mathlib `LinearMap.normDet_sq_eq_det_gram`.
**Checks.**

- The adapted columns (1,1),(0,1) give Gram determinant 1 = 2·(1/2).
- A sign-reversed coordinate basis has determinant −1 but Gram determinant 1.
- Empty Gram determinants multiply as 1 = 1·1.

Prove `gram_det_biorthogonal` (0.2.4): for real bases b,d of E indexed by Fin n satisfying `inner(b_i,d_j)=δ_ij`, det Gram(b)·det Gram(d)=1. This includes n=0 and does not say either basis is orthonormal.
b and d are actual real bases, with the displayed mixed inner products.
(Source: Horesh–Karasik2023, Corollary A.3, published p.1285, reciprocal Gram determinants; proof of A.1, p.1284, biorthogonality.)
*Needs:* Mathlib `stdOrthonormalBasis`, `OrthonormalBasis.sum_inner_mul_inner`, `Matrix.det_mul`, `Matrix.det_conjTranspose`, Mathlib `LinearMap.normDet_sq_eq_det_gram`.
**Checks.**

- The paired real bases 2 and 1/2 have Gram determinants 4 and 1/4.
- Gram matrices [[2,1],[1,1]] and [[1,−1],[−1,2]] have determinant product 1.
- Two copies of the basis vector 2 are not a biorthogonal pair: their Gram determinant product is 16, not 1.

Prove `dual_projection_comap` (0.2.5): for any Z-submodule Δ of E and real subspace W, let π:E→W-perp be orthogonal projection. The intrinsic inner dual of π(Δ) equals the comap of the ambient inner dual Δ* along W-perp→E: (π(Δ))*=Δ*∩W-perp. Here every dual is the BilinForm.dualSubmodule with the real inner product. No discreteness, fullness or rationality is required for this equality of submodules.
Dual means integer-valued pairing with every member of the submodule; the intrinsic dual is formed inside W-perp.
(Source: Horesh–Karasik2023, Proposition B.5, published p.1291, corrected pairing proof.)
*Needs:* Mathlib `LinearMap.BilinForm.dualSubmodule`, `ZLattice.comap`, `Submodule.inner_orthogonalProjectionOnto_eq_of_mem_left`.
**Checks.**

- The integral span of any finite real orthonormal basis is self-dual for the integer-valued inner pairing.
- For Δ=2Z in R the dual is (1/2)Z, so an arbitrary ambient lattice cannot be substituted for its dual.
- The dual of the projected Z² lattice in the diagonal's orthogonal line is exactly Z² intersected with that line.

Prove `orthogonal_intersection_basis` (0.2.6): Under the full-lattice and rational-intersection hypotheses on Δ,W,L, assume Δ*=Δ for the real inner pairing. Then there exist s and a real basis q of W-perp indexed by Fin s such that `span_Z(q)=Δ∩W-perp`, with s=dim W-perp. Thus the primitive orthogonal intersection is a discrete full lattice in its intrinsic space.
Ambient self-duality Δ*=Δ is required, not merely covolume one or integrality.
(Source: Horesh–Karasik2023, Corollary A.2, p.1285, and Proposition B.5, p.1291.)
*Needs:* Mathlib `Module.Basis.ofZLatticeBasis`, `LinearMap.BilinForm.dualBasis`, `LinearMap.BilinForm.dualSubmodule_span_of_basis`, `ZSpan.discreteTopology_pi_basisFun`, `instIsZLatticeRealSpan`, 0.2 `saturated_adapted_basis`, 0.2 `projected_adapted_basis`, 0.2 `dual_projection_comap`.
**Checks.**

- The orthogonal intersection for the diagonal in Z² is the integral span of a real basis indexed by one element.
- The orthogonal intersection for the full plane has an empty real basis.
- The orthogonal intersection for the zero subspace in the plane has a two-element real basis.

Prove `saturated_adapted_basis_of_basis` (0.2.7): if W is a real subspace whose intersection with L spans W, every prescribed integral basis c:Fin r→(L∩W) extends to an integral basis b of L indexed by Fin r disjoint-union Fin s, with r+s=d and initial vectors exactly `c_i` in E.
L∩W means the lattice comap along W→E. The input c is a basis of this saturated intersection, not an independent family of nontrivial index.
(Source: Henk2002, p.3, simultaneous integral-basis statement before (2.1).)
*Needs:* Mathlib `Module.Basis.constr`, `Module.Basis.equiv`, `Module.finrank_eq_card_basis`, `ZLattice.rank`, 0.2 `saturated_adapted_basis`.
**Checks.**

- The columns (1,1),(0,−1) have determinant −1, so orientation reversal is allowed.
- Every matrix with first column (2,0) has even determinant, hence cannot be an integral basis of Z².

### 0.3 Covolumes of projections, duals and primitive intersections

*Standing hypotheses.* E is a finite-dimensional real normed inner-product space. All subspaces carry the inherited inner product; all volumes are their canonical intrinsic Euclidean volumes, including volume one in dimension zero.

Prove `covolume_projection` (0.3.1): Under the full-lattice and rational-intersection hypotheses on Δ,W,L, the projected lattice P=π(Δ) in W-perp satisfies covol(P)=covol(Δ)/covol(L), with canonical intrinsic Euclidean volumes. No unimodularity or self-duality of Δ is assumed.
Δ is a discrete full Z-submodule of E. W is a real subspace. L is the comap of Δ along W→E; `span_R(L)=W`, written intrinsically as `span_R(L in W)=top`. P is the image of Δ under orthogonal projection E→W-perp.
(Source: Horesh–Karasik2023, Proposition B.4, published p.1290.)
*Needs:* Mathlib `Module.Basis.ofZLatticeBasis`, `Module.Basis.restrictScalars`, `ZLattice.covolume_pos`, 0.2 `saturated_adapted_basis`, 0.2 `projected_adapted_basis`, 0.2 `gram_det_adapted_projection`, Tau Ceti `ZLattice.covolume_sq_eq_det_gram`.
**Checks.**

- The projected Z² lattice off the diagonal has intrinsic covolume 1/√2.
- The zero lattice in zero-dimensional Euclidean space has intrinsic covolume 1.
- For Δ=2Ze₁⊕3Ze₂ and L=2Ze₁ the projected covolume is 3=6/2, not 1/2.

**Reciprocal dual covolume** (0.3.2). For a discrete full lattice `L` in a finite-dimensional real inner-product space, the inner dual `L^∨ = ZLattice.dual L`, which is `LinearMap.BilinForm.dualSubmodule (innerₗ E) L`, is again discrete and full, and `covol(L^∨) = covol(L)⁻¹`: this is Tau Ceti's `ZLattice.covolume_dual` (`TauCeti/Algebra/Module/ZLattice/Covolume.lean`), not restated here. The target here is the transport to lower rank: for a discrete subgroup `Λ` of `E` with real span `W`, `Λ` is a full lattice in `W` with the inherited inner product, its dual taken inside `W` is a full lattice there, and the two intrinsic covolumes are reciprocal. In rank zero, `W = 0`, both covolumes are `1`.
*Needs:* Tau Ceti `ZLattice.dual` and `ZLattice.covolume_dual`, Mathlib `ZLattice.comap` and `Submodule.subtype`.
**Checks.**

- The ambient inner dual of the zero subgroup in R is all of R, not a discrete full lattice; the span/projection consumers must dualize a lower-rank lattice inside its span.
- For `L = 2ℤ ⊂ ℝ` the dual is `½ℤ`, with covolumes `2` and `1/2`.
- For `ℤ(1,1) ⊂ ℝ²`, the dual inside its line is `ℤ(1/2,1/2)`, of intrinsic covolume `1/√2 = (√2)⁻¹`; the ambient dual `{x : x₁ + x₂ ∈ ℤ}` is not discrete.

Prove `primitive_orthogonal_covolume` (0.3.3): let Δ be a discrete full self-dual lattice in E for the real inner pairing, and W a real subspace such that L=Δ∩W spans W. Then K=Δ∩W-perp is a full lattice in W-perp and covol(K)=covol(L), intrinsically. In particular, for rational W in `R^n` and `Δ=Z^n`, the primitive intersections `W∩Z^n` and `W-perp∩Z^n` have equal covolumes. This includes n=0, W=0 and W=E.
Δ is a discrete full Z-submodule of E. W is a real subspace. L is the comap of Δ along W→E; `span_R(L)=W`, written intrinsically as `span_R(L in W)=top`. P is the image of Δ under orthogonal projection E→W-perp. Self-duality Δ*=Δ is explicit. For `Z^n` use the integral span of the standard orthonormal basis; rational W means its integral intersection spans it.
(Source: Horesh–Karasik2023, Corollary B.6, published p.1291; Couveignes2020 p.493 uses its standard-lattice case.)
*Needs:* Mathlib `LinearMap.BilinForm.dualSubmodule_span_of_basis`, `LinearMap.BilinForm.dualBasis_eq_iff`, `OrthonormalBasis.inner_eq_ite`, `ZLattice.covolume_pos`, 0.2 `orthogonal_intersection_basis`, 0.2 `saturated_adapted_basis`, 0.2 `projected_adapted_basis`, 0.3 `covolume_projection`, Tau Ceti `ZLattice.covolume_dual` as transported in §0.3.2, 0.2 `dual_projection_comap`.
**Checks.**

- Both primitive diagonal and antidiagonal intersections in Z² have intrinsic covolume √2.
- Replacing the primitive generator (1,1) by (2,2) doubles its one-dimensional covolume while leaving its orthogonal line unchanged.
- The primitive diagonal and antidiagonal generators form an index-two sublattice, not an integral basis of Z².

### Examples

The basis `(2,0),(0,3)` spans a lattice of covolume `6` and Gram determinant `36 = 6²`, as Tau Ceti's `ZLattice.covolume_sq_eq_det_gram` predicts; the unimodular shear `(1,0),(1,1)` of the standard basis has covolume and Gram determinant `1`. `ℤ(1,1)` in its own line has intrinsic covolume `√2` and Gram determinant `2`, while the ambient plane gives it volume `0`. For `W = ℝ(1,2) ⊂ ℝ²` and `Δ = ℤ²`, the intersections `W ∩ ℤ² = ℤ(1,2)` and `W^⊥ ∩ ℤ² = ℤ(2,−1)` both have covolume `√5`, as 0.3.3 predicts. The empty family in the zero space has Gram determinant `1` and the zero lattice has covolume `1`.

### Dependencies

Tau Ceti `ZLattice.dual` and `ZLattice.covolume_dual`, through the transport of 0.3.2; Mathlib `ZLattice.covolume` and `covolume_eq_det_mul_measureReal`, `Matrix.gram`, `Submodule.exists_smith_normal_form_of_le`, `LinearMap.BilinForm.dualSubmodule` and the orthogonal-projection API.

## Layer 1: Elementary volume bounds and squared-norm minima

This layer proves the elementary ordered-product and ball-volume bounds that the counting arguments of Layer 4 use (1.1), and compares the real successive minima with Tau Ceti's natural-valued squared-norm successive minima `TauCeti.IntegralLattice.successiveMinimum` of a positive definite integral lattice (1.2). Positivity and index monotonicity of the successive minima and the upper half of Minkowski's second theorem are Tau Ceti's `ZLattice.successiveMin_pos`, `ZLattice.monotone_successiveMin` and `ZLattice.prod_successiveMin_mul_measure_le_two_pow_mul_covolume`. The rest of the successive-minima calculus, the lower half of Minkowski's second theorem and the linear forms theorem are consumed from SuccessiveMinima, as listed under *Exact supplier contracts*. Throughout, `λ_i(L, K)` is Tau Ceti's body minimum `ZLattice.successiveMin L K i`, which SuccessiveMinima 1.1 identifies with its foundational definition: a real number indexed by `i : Fin d`, `d = dim E`, with `i` meaning the `(i+1)`-st minimum.

### 1.1 Elementary product and volume bounds

Couveignes2020, §3, printed p.494 (physical PDF p.8), ordered norms and intrinsic closed-ball volume supplies `ordered_tail_product`, `ordered_product_root_bound`, `orthonormal_cube_volume`, `inscribed_cube`, `intrinsic_ball_lower_bound`.

Prove `ordered_tail_product` (1.1.1): for monotone a:Fin n→R with `a_j≥1`, every i:Fin n satisfies `a_i^(n−i.val)≤∏j a_j`.
Indices are zero-based; tail length n−i.val is strictly positive. The lower bound 1 and monotonicity are both load-bearing.
**Checks.**

- For (1,2,4), the three left sides are 1,4,4 and total product is 8.
- Dropping `a_j≥1` fails for (1/2,2): final term 2 exceeds total product 1.
- Dropping ordering fails for (4,1): first square 16 exceeds product 4.

Prove `ordered_product_root_bound` (1.1.2): if a:Fin n→R is monotone, `a_j≥1`, and `∏j a_j≤V`, then `a_i≤V^(1/(n−i.val))` for every i:Fin n, using Real.rpow.
V≥1 follows from the hypotheses; no negative-base root. n−i.val>0 follows from i:Fin n; n=0 has no requested index.
*Needs:* Mathlib `Real.le_rpow_inv_iff_of_pos`, 1.1 `ordered_tail_product`.
**Checks.**

- All terms 1 and V=1 give equality.
- For (1,2,4),V=8, the final bound has exponent 1, not 1/0.
- For (2,2),V=4, the first bound 2≤√4 is exact.

Prove `orthonormal_cube_volume` (1.1.3): for a full real orthonormal basis b:Fin n→E and r≥0, `volume_E{x : every |(b.repr x)_i|≤r}=ENNReal.ofReal((2r)^n)`.
E finite-dimensional with Borel structure and canonical volume. n=0 and r=0 allowed; no new cube type.
*Needs:* Mathlib `OrthonormalBasis.measurePreserving_repr`, `PiLp.volume_preserving_ofLp`, `Real.volume_Icc_pi`.
**Checks.**

- n=0,r=0 gives volume 1.
- n=1,r=0 gives volume 0.
- n=2,r=3 gives 36, not 9: r is half-side length.

Prove `inscribed_cube` (1.1.4): for a real orthonormal basis b:Fin n→E and n>0, the coordinate cube `|(b.repr x)_i|≤1/√n` is contained in `closedBall_E(0,1)`.
The norm is Euclidean and b orthonormal; a general algebraic basis is insufficient. The normalized radius requires n>0.
*Needs:* Mathlib `EuclideanSpace.real_norm_sq_eq`.
**Checks.**

- n=1 gives [−1,1], whose endpoints have norm 1.
- n=4 gives half-side 1/2; the vertex with all four coordinates 1/2 has squared norm 1.
- Half-side 1 fails for n=2 at (1,1).

Prove `intrinsic_ball_lower_bound` (1.1.5): for a finite-dimensional real inner-product space E with an orthonormal basis indexed by Fin n and n>0, `ENNReal.ofReal((2/√n)^n)≤volume_E(closedBall_E(0,1))`. The real lower constant equals `2^n·n^(−n/2)`.
Intrinsic volume on E; for a proper subspace of `R^M` instantiate E with the subspace. This is a closed ball, not its boundary sphere. Dimension zero has unit volume and is separate from division by √0.
*Needs:* 1.1 `orthonormal_cube_volume`, 1.1 `inscribed_cube`.
**Checks.**

- n=1 gives exact lower bound 2.
- n=4 gives lower constant 1.
- n=2 gives lower constant 2, not 4; ambient volume of a ball in a proper subspace is zero and cannot satisfy this intrinsic estimate.

### 1.2 Squared-norm minima

**Squared-norm minima** (1.2.13a). These are Tau Ceti's, not restated here. For `L : TauCeti.IntegralLattice V`, with `V` a rational vector space, and a zero-based index `i : Fin (rank L)`, write `λ_i^sq(L)` for `TauCeti.IntegralLattice.successiveMinimum L i`: the least natural number `N` for which some `i+1` `ℤ`-linearly independent vectors of `L` satisfy `L.integralNorm x ≤ N` (`TauCeti/LinearAlgebra/IntegralLattice/PosDef/SuccessiveMinima.lean`). It is a value of the form `B(x,x)`, not a length; these are the minima that IntegralLattices plans as the `ℤ`-case of its successive minima.
The pinned API used here: the threshold form `TauCeti.IntegralLattice.successiveMinimum_le_iff`, `λ_i^sq(L) ≤ N ↔ ∃ v : Fin (i.val+1) → L, LinearIndependent ℤ v ∧ ∀ j, L.integralNorm (v j) ≤ N`, for every integral lattice; monotonicity in `i`, `TauCeti.IntegralLattice.monotone_successiveMinimum`; `λ_0^sq(L) = L.minimum` for positive semidefinite `L` of positive rank, `TauCeti.IntegralLattice.IsPosSemidef.successiveMinimum_zero`; simultaneous attainment for positive semidefinite `L`, a family `v : Fin (rank L) → L` with `LinearIndependent ℤ v` and `L.integralNorm (v i) = λ_i^sq(L)` for every `i`, `TauCeti.IntegralLattice.IsPosSemidef.exists_linearIndependent_integralNorm_eq_successiveMinimum`; and positivity for positive definite `L`, `TauCeti.IntegralLattice.IsPosDef.successiveMinimum_pos`. Integral and rational independence agree for vectors in this torsion-free carrier. Attaining vectors need not form a `ℤ`-basis. The real-body comparison belongs to §1.2.14.
(Source: Evertse2023 §2.3, Lemma 2.8, printed pp.23–24, for the greedy attainment argument; Tau Ceti `TauCeti.IntegralLattice.minimum` and `TauCeti.IntegralLattice.IsPosSemidef.isLeast_minimum`, for the natural-valued first-minimum convention.)
*Needs:* Tau Ceti `TauCeti.IntegralLattice.successiveMinimum` with the five declarations above, `TauCeti.IntegralLattice.integralNorm`, `TauCeti.IntegralLattice.IsPosDef` and `TauCeti.IntegralLattice.minimum`.
**Checks.**

- A positive rank-one Gram matrix `[4]` has squared minimum `4`: threshold `3` fails and threshold `4` holds.
- For `diag(1,4)` the squared minima are `(1,4)`, simultaneously attained by the coordinate vectors; for the `A₂` Gram matrix `[[2,1],[1,2]]` both squared minima are `2`, attained by `e₁` and `e₂`.
- For the semidefinite Gram matrix `diag(0,4)` both `λ_0^sq` and `min L` are `0`, attained by the nonzero vector `e₁`, while `λ_1^sq = 4`: the identification `λ_0^sq(L) = min L` survives semidefiniteness, and positive definiteness is what makes every `λ_i^sq` positive. For the indefinite Gram matrix `[−1]` no nonzero vector has a natural norm, so `min L` is the junk value `0` of an empty natural infimum.
- For `diag(1,1)` the attaining pair `(1,0),(1,1)` is linearly independent with norms `(1,2)`, not `(1,1)`; the pair `(1,0),(0,1)` attains, and attainment is a statement about some family, not every independent one.

Prove `sqSuccessiveMin_eq_sq_successiveMin` (1.2.14): let `L : TauCeti.IntegralLattice V` be positive definite, with `V` a rational vector space; let `E = ℝ ⊗[ℚ] V` be its real model space, with the inner product extending `B`, and `e(L) = TauCeti.IntegralLattice.realModel L hL` the image `1 ⊗ L`, a discrete full lattice in `E` with `‖1 ⊗ x‖² = B(x,x)` (`TauCeti.IntegralLattice.norm_sq_realModelMap`). For `i : Fin (rank L)`, transported to `Fin (dim_ℝ E)` along `TauCeti.IntegralLattice.RealModelSpace.finrank_eq`, the squared-norm minimum `λ_i^sq(L)` of §1.2.13a, a natural number, equals `λ_i(e(L), euclideanUnitBall)²`, where `euclideanUnitBall` is the closed unit ball of `E` as a `ConvexBody`. In rank zero there is no index and the statement is empty.
The squared-norm minima count `ℤ`-independence in `L` and the real minima count `ℝ`-independence in `E`; these agree on `L`. Vectors of the torsion-free carrier are `ℤ`-independent exactly when they are `ℚ`-independent in `V`, and `x ↦ 1 ⊗ x` carries `ℚ`-independent vectors of `V` to `ℝ`-independent vectors of `ℝ ⊗[ℚ] V`, because it carries a `ℚ`-basis of `V` extending them to an `ℝ`-basis (Mathlib `Module.Basis.baseChange`); the converse is immediate, since a rational relation among the `x_j` is a real relation among the `1 ⊗ x_j`. Discreteness of `e(L)` plays no part in this step. Write `λ = λ_i(e(L), euclideanUnitBall)`, which is `≥ 0` as an infimum of nonnegative dilation factors, and `N = λ_i^sq(L)`. The threshold form `TauCeti.IntegralLattice.successiveMinimum_le_iff` at `N` gives `i+1` independent vectors of `L` with `B(x,x) ≤ N`, whose images lie in `√N · closedBall(0,1)`; so `λ ≤ √N` by `ZLattice.successiveMin_le_iff_finrank` at `t = √N`, and `λ² ≤ N`. Conversely `ZLattice.successiveMin_le_iff_finrank` at `t = λ` gives `i+1 ≤ dim span(e(L) ∩ closedBall(0,λ))`, so that set contains `i+1` independent vectors `1 ⊗ x_j` with integers `B(x_j,x_j) ≤ λ²`; the threshold form at `⌊λ²⌋` gives `N ≤ ⌊λ²⌋ ≤ λ²`. Positivity of `λ` is not used.
(Source: direct comparison of the two infimum definitions, Evertse2023, §2.3, Definition and Lemma 2.8, printed p.23.)
*Needs:* Tau Ceti `TauCeti.IntegralLattice.realModel`, `TauCeti.IntegralLattice.norm_sq_realModelMap`, `TauCeti.IntegralLattice.RealModelSpace.finrank_eq`, `TauCeti.IntegralLattice.realModelCarrierEquiv`, §1.2.13a (`TauCeti.IntegralLattice.successiveMinimum_le_iff`), Tau Ceti `ZLattice.successiveMin_le_iff_finrank` (at `t = √N` and at `t = λ`), Mathlib `Module.Basis.baseChange`, `Real.sInf_nonneg` and `Int.le_floor`.
**Checks.**

- In rank one with Gram entry 4 the real minimum is 2 and the squared minimum is 4; equating them without the square is false.
- For the Gram matrix diag(1,4) the squared minima are (1,4) and the real minima are (1,2).
- For Z² with the identity Gram matrix both squared minima and both real minima are 1.

### Examples

For `(1,2,4)` the tail powers of 1.1.1 are `1, 4, 4`, all at most the total product `8`, and 1.1.2 with `V = 8` bounds the last entry by `8¹`. For the Gram matrix `diag(1,4)` the squared-norm minima are `(1,4)` and the real minima of the unit ball in the real model are `(1,2)`, as 1.2.14 predicts.

### Dependencies

SuccessiveMinima Layer 1 (the body minima `successiveMin` and its 1.4, pinned as Tau Ceti's `ZLattice.successiveMin` and `ZLattice.successiveMin_le_iff_finrank`), for 1.2.14; Tau Ceti's real model and squared-norm successive minima (`TauCeti/Algebra/Module/ZLattice/RealModel.lean`, `TauCeti/LinearAlgebra/IntegralLattice/PosDef/SuccessiveMinima.lean`), for 1.2.13a and 1.2.14; Mathlib `OrthonormalBasis.measurePreserving_repr`, `Real.volume_Icc_pi` and `Real.le_rpow_inv_iff_of_pos`, for 1.1.
## Layer 2: Integral quadratic and hermitian lattices

This layer builds the arithmetic of integral quadratic and hermitian lattices over a Dedekind domain `R` with fraction field `K`, not only over `ℤ`: the carrier is a full `R`-submodule of a `K`-quadratic space on which the quadratic map takes values in `R`, with no basis stored. Localisation at a prime and descent from a completion (2.2) let every local question be asked of a lattice over a discrete valuation ring, and lattices glue from local data that agree with a given lattice almost everywhere (2.2.6). The genus and the proper spinor genus (2.4) are defined over a number field with the spin image taken place by place; for hermitian lattices over a number field, 2.4 adds Shimura's special genera and Kneser's neighbours (2.4.7, 2.4.8). The local theory has three branches: invariant factors and the index of two lattices over a DVR (2.5), Voight’s atomic normal forms over a DVR of any characteristic, dyadic and characteristic-two cases included (2.6), and the hermitian, quaternionic and signed hermitian variants (2.7–2.9): for hermitian lattices the scale, norm and volume, the Jordan splittings and the unimodular and norm-maximal lattices over a local field (2.7), and for hermitian spaces Witt's theorems over every field with involution and the classification over a nonarchimedean local field (2.9). The field-level comparisons of 2.1 and the ℤ-lattice comparisons of 2.3 are the exact bridges to QuadraticFormInvariants, GlobalQuadraticForms and the two IntegralLattices roadmaps, with the convention `q(x) = B(x,x)/2` made explicit at every crossing.

### 2.1 Comparisons with the field theory

2.1.1. Prove that for a finite-dimensional field space with 2 invertible, passage from a nondegenerate symmetric pairing B to q(x)=B(x,x)/2 identifies its categorical hyperbolic plane with the hyperbolic plane `xy` of QuadraticFormInvariants Layer 1. The integral hyperbolic plane over Z needs no division by 2.
(Source: QuadraticFormInvariants, Layer 1, hyperbolic decomposition and Witt cancellation, in its supplier README.)
*Needs:* 2.2 `IntegralQuadraticLattice.ofCarrier`, QuadraticFormInvariants Layer 1.

2.1.2. Prove that in a basis of the generic space, the plain quadratic discriminant of QuadraticFormInvariants Layer 3 of q=B(x,x)/2 is the square class of `2^(−n) det Gram(B)`, and signed discriminant multiplies by `(−1)^(n(n−1)/2)`. Basis changes multiply by a square.
(Source: QuadraticFormInvariants, Conventions and Layer 3, plain and signed discriminants, in its supplier README.)
*Needs:* 2.2 `IntegralQuadraticLattice.ofCarrier`, QuadraticFormInvariants Layer 3.

2.1.3. The comparison of the exact-category Witt group `W₀` with the field Witt ring of QuadraticFormInvariants Layer 4 is 6.4.2a, stated after `ExactW0` is constructed.

2.1.4. Prove that the generic quadratic form of an integral lattice uses the Brauer-valued Hasse and Clifford invariants of QuadraticFormInvariants Layer 5, with its signed/plain discriminant conventions; integral basis change preserves these through the generic isometry. No complete invariant claim over a general field is made.
(Source: QuadraticFormInvariants, Layer 5, Hasse and Clifford invariants, in its supplier README.)
*Needs:* 2.2 `IntegralQuadraticLattice.ofCarrier`, QuadraticFormInvariants Layer 5.

2.1.5. Prove that for a characteristic-zero nonarchimedean local field, generic nondegenerate quadratic spaces are isometric exactly when dimension, plain discriminant and local Hasse sign agree. Completed integral lattices with those generic invariants can still be inequivalent.
(Source: QuadraticFormInvariants, Layer 6, local Hasse invariant and local classification, in its supplier README.)
*Needs:* 2.2 `IntegralQuadraticLattice.ofCarrier`, QuadraticFormInvariants Layer 6.

2.1.6. Prove that for the generic nondegenerate quadratic form over a number field, a nonzero isotropic vector exists exactly when one exists at all finite and real completions. Integral representation of a prescribed value requires additional lattice conditions.
(Source: GlobalQuadraticForms, Layer 5, Hasse–Minkowski isotropy, in its supplier README.)
*Needs:* 2.2 `IntegralQuadraticLattice.ofCarrier`, GlobalQuadraticForms Layer 5.

2.1.7. Prove that local generic isometry at every finite and real place gives a single generic K-isometry. It does not identify the embedded lattices; the integral-genus relation and its class set retain precisely that extra problem.
(Source: GlobalQuadraticForms, Layer 6, local-to-global isometry, in its supplier README.)
*Needs:* 2.2 `IntegralQuadraticLattice.ofCarrier`, GlobalQuadraticForms Layer 6.

### 2.2 Integral quadratic lattices over a Dedekind domain, localisation and descent

For 2.2.3, 2.2.4: R is a Dedekind domain; intersections are in the fixed K-space. This detects embedded submodule equality, not the existence of a compatible family of integral isometries.

Define `IntegralQuadraticLattice.ofCarrier` (2.2.1): for a Dedekind domain R with fraction field K, a finite-dimensional K-space V and q:V→K quadratic, an integral quadratic lattice is L:Submodule R V with Submodule.IsFullLattice K L and q(L)⊆R. Nondegeneracy of q and unimodularity of its integral polar pairing are separate predicates. There is no global free-basis field.
K has characteristic different from 2 for the field-classification interface; the integral quadratic-map definition itself does not require 2 to be a unit in R. The embedding R→K and scalar tower are fixed. Invariant-factor and genus work uses a nondegenerate generic fibre.
The basic theory includes bundling a full finite submodule and q with q(L)⊆R; returning the original R-submodule, preserving its IsFullLattice instance; the restricted R-quadratic map extends back to q on the K-span; for fixed q, equal carriers yield equal bundled integral-lattice data.
(Source: Voight2026, §9.3 Definition 9.3.1 and §9.7 Definitions 9.7.1–9.7.8, printed pp.137,144–145.)
The integral-lattice structure is defined for any commutative ring `R` with an `R`-algebra field `K`; the Dedekind hypothesis belongs to the theorems of 2.2.2–2.2.5.
*Needs:* Mathlib `Submodule.IsFullLattice`, `QuadraticMap`, `QuadraticForm`.
**Checks.**

- R=Z, K=Q, L=Z and q(x)=x² give an integral lattice whose polar pairing is 2xy and is not unimodular.
- Over a non-Dedekind base such as `R = ℤ[√−3]` the structure still makes sense, but 2.2.3 (recovery from localisations) is a Dedekind statement and is not claimed there.
- The integral symmetric pairing B(x,y)=xy on Z does not make q(x)=B(x,x)/2 integral.
- A nonprincipal fractional ideal is allowed as an R-lattice; no constructor asks for an R-basis.

Construct `IntegralQuadraticLattice.localize` (2.2.2): for a nonzero prime p of R, extend L to `L_(p)=L⊗R R_(p)`, viewed as the span of L in the same K-space; extend its quadratic map and coefficient line by scalar change. Integral values and full finite generation are preserved.
Use localization `R_(p)`, not completion `R_p`; the latter changes the ambient field. No global freeness is assumed.
The basic theory includes returning the `R_(p)`-lattice and restricted quadratic form; x lies in `L_(p)` iff s x lies in L for some s∈R\p; an integral isometry localizes, preserving identity and composition.
(Source: Voight2026, §9.4, (9.4.1)–(9.4.5), printed pp.139–140.)
This variant localises at a prime of a Dedekind domain inside the fixed fraction-field space; it keeps completion, which changes the ambient field, for 2.2.5.
*Needs:* 2.2.1 `IntegralQuadraticLattice.ofCarrier`.
**Checks.**

- `Z_(2)` contains 1/3 and excludes 1/2; this is not Z₂.
- Localizing a nonprincipal coefficient ideal makes it principal at a nonzero prime of a Dedekind domain.
- Localizing the zero-dimensional lattice still gives the zero-dimensional lattice.

2.2.3. Prove `IntegralQuadraticLattice.le_iff_local`: for full R-lattices L,M in a fixed fraction-field K-space over a Dedekind domain, L is contained in M iff `L_(p)` is contained in `M_(p)` for every maximal ideal p.

(Source: Voight2026, Lemma 9.4.6 and Corollary 9.4.7, printed p.140.)
*Needs:* 2.2.4, 2.2 `IntegralQuadraticLattice.localize`.
**Checks.**

- 2Z is contained in Z at every prime, and the reverse inclusion fails at prime 2.
- For equal lattices all local containments hold, with denominator 1.
- For `L=ℤ` and `M=6ℤ`, the containment fails at both 2 and 3; testing only one other prime cannot detect it.

2.2.4. Prove `IntegralQuadraticLattice.mem_iff_local`: for a full R-lattice L in a fixed fraction-field K-space over a Dedekind domain, L equals the intersection of its localizations `L_(p)` over maximal ideals p, as embedded submodules. Local membership means that some denominator outside p carries the vector into L.

(Source: Voight2026, Lemma 9.4.6 and Corollary 9.4.7, printed p.140.)
*Needs:* 2.2 `IntegralQuadraticLattice.localize`.
**Checks.**

- 2Z and Z differ at the prime 2, though their Q-spans coincide.
- For equal embedded localizations the conclusion is L=M; independent local isometries do not supply a single global integral isometry.
- The intersection of the embedded `ℤ_(p)` over all rational primes is ℤ; using the completions would not give an intersection inside ℚ.

2.2.5. Prove that if R is a DVR with fraction field K and completion R̂ with fraction field K̂, extension L↦L⊗R R̂ and intersection N↦N∩V are inverse bijections between full R-lattices in finite-dimensional V and full R̂-lattices in V⊗K K̂.
Intersection uses the canonical injection V→V⊗K K̂. Finite-generation and torsion-free hypotheses are retained; a torsion R-module is not declared free.
(Source: Voight2026, §9.5 (9.5.1)–(9.5.4), Lemma 9.5.3 and full proof, printed pp.142–143.)
*Needs:* 2.2.2 `IntegralQuadraticLattice.localize`.
**Checks.**

- The descent of 2Z₂⊂Q₂ is `2Z_(2)⊂Q`, not 2Z as a global lattice.
- The finite quotient comparison `R/p^e≅R̂/p^e` for e≥1 is essential to lifting completed generators.

2.2.6. Prove that full lattices glue from local data. Let R be a Dedekind domain with fraction field K, V a finite-dimensional K-space and L a full R-lattice in V. For every maximal ideal p of R let `Λ_p ⊆ V` be a full `R_(p)`-lattice, with `Λ_p = L_(p)` for all but finitely many p. Then `M = ⋂_p Λ_p` is a full R-lattice with `M_(p) = Λ_p` for every p, and it is the only full R-lattice with these localizations. The same holds with completions: for full `R_p`-lattices `Λ̂_p ⊆ V ⊗_K K_p` with `Λ̂_p = L ⊗_R R_p` for all but finitely many p, there is exactly one full R-lattice M with `M ⊗_R R_p = Λ̂_p` for every p. If an R-algebra `𝒪` acts K-linearly on V and every `Λ_p` is stable under `𝒪`, then so is M: for `x ∈ M` and `a ∈ 𝒪`, `ax ∈ Λ_p` for every p. In particular, when R is the ring of integers of a number field, an element `g = (g_p)` of `GL(V)(A_f)` has `g_p(L ⊗_R R_p) = L ⊗_R R_p` for almost all p, and `gL` denotes the full lattice with completions `g_p(L ⊗_R R_p)`.
The proof: let S be the finite set of p with `Λ_p ≠ L_(p)` and choose `d ∈ R ∖ 0` with `dL_(p) ⊆ Λ_p ⊆ d^(−1)L_(p)` for p ∈ S; then `dL ⊆ M`, and `M ⊆ d^(−1)L` by 2.2.4, so M is finitely generated (R is noetherian) and spans V. An `x ∈ Λ_p` lies in `Λ_q` for all but finitely many q, since it lies in `c^(−1)L` for some `c ∈ R ∖ 0`; the Chinese remainder theorem gives `s ∈ R ∖ p` lying in a high power of each of the finitely many other primes concerned, so `sx ∈ M` and `M_(p) = Λ_p`. Uniqueness is 2.2.4. The completed form follows at each p from 2.2.5, applied to the discrete valuation ring `R_(p)`. As in 2.2.3–2.2.4, this concerns embedded lattices, not isometries.
(Source: Voight2026, Theorem 9.4.9, printed p.141, and for completions Lemma 9.5.3 with the remark after it, printed pp.142–143; O'Meara 1963, §81; Kirschmer 2016, §10.1, p. 151, for the lattice attached to an adelic element.)
*Needs:* 2.2 `IntegralQuadraticLattice.localize`, 2.2.4, 2.2.5; Mathlib `IsLocalization`, `IsDedekindDomain.HeightOneSpectrum`.
**Checks.**

- For R = ℤ, L = ℤ, `Λ_2 = 2ℤ_(2)` and `Λ_p = ℤ_(p)` for odd p, the glued lattice is 2ℤ.
- The finiteness condition is needed: no full lattice has the localizations `pℤ_(p)` at every prime p, because their intersection is 0.

### 2.3 Comparisons with symmetric ℤ-lattices

2.3.1. Prove that for R=Z,K=Q and a symmetric integral pairing B, the GN integral hermitian carrier with trivial involution recovers the completed IntegralLattices carrier. For an integral quadratic q use B=polar(q), not q(x)=B(x,x)/2 without the evenness condition.
(Source: Completed/IntegralLattices, Layer 1, embedded rational carrier and restricted integer pairing, in its supplier README.)
*Needs:* 2.2 `IntegralQuadraticLattice.ofCarrier`, Completed IntegralLattices Layer 1.

2.3.2. Prove that under the same symmetric Q-space specialization, GN hermitian dual equals B.dualSubmodule L as embedded Z-submodules. The quotient L∨/L and its determinant cardinality are the discriminant group of Completed IntegralLattices Layer 2, for nondegenerate integral L.
(Source: Completed/IntegralLattices, Layer 2, duality and discriminant group, in its supplier README.)
*Needs:* 2.2 `IntegralQuadraticLattice.ofCarrier`, Completed IntegralLattices Layer 2.

2.3.3. Prove that for the specialization, intermediate L⊂M⊂L∨ correspond through Completed IntegralLattices Layer 4 to subgroups of `A_L`. Integral M requires vanishing of the bilinear form; even M requires the quadratic refinement. A subgroup isotropic only for a quadratic form is used only when L is even.
(Source: Completed/IntegralLattices, Layer 4, integral and even overlattice correspondences, in its supplier README.)
*Needs:* 2.2 `IntegralQuadraticLattice.ofCarrier`, Completed IntegralLattices Layer 4.

### 2.4 Genus and proper spinor genus

Define `IntegralGenus.localIsometry` (2.4.1): within a fixed nondegenerate quadratic K-space (V,q), two integral R-lattices belong to the same genus when their completed lattices are isometric under `O(q_v)(K_v)` at every nonzero prime v. If quadratic spaces themselves vary, also require the archimedean signature data and the rational-space identification from GlobalQuadraticForms. Genus classes are integral isometry classes inside this equivalence class.
R is the ring of integers of a number field, or a specified localization with exactly its retained places. Genus, rational isometry and global integral isometry have separate types and separate quotient relations.
The basic theory includes a local isometry at each retained finite place, with archimedean data when spaces vary; the genus relation is an equivalence relation; a global integral isometry determines a genus relation; Integral-isometry classes of lattices in the fixed genus.
(Source: Voight2026, Definition 9.7.13, printed p.146; completion comparison §9.5.)
This variant is over a number ring or its localisation, with archimedean data as part of the definition.
*Needs:* 2.2 `IntegralQuadraticLattice.ofCarrier`, 2.2.5, QuadraticFormInvariants Layer 6, GlobalQuadraticForms Layer 6.
**Checks.**

- In fixed (Q,x²), Z and 2Z are rationally in the same ambient space but not in one integral genus.
- A global integral isometry yields local isometries at every place.
- Opposite real signatures cannot be identified when ambient spaces vary.

2.4.2. Prove that for a nondyadic nonarchimedean local field and nondegenerate unimodular lattice of rank at least two, the proper stabilizer spinor norm image is R×K×².
(Source: Schulze-Pillot2021v2, §9.2, Lemma 9.19, printed pp.126–127.)
Tau Ceti's `TauCeti.QuadraticMap.map_spinorNorm_comap_integralOrthogonalSubgroup_eq_unitSquareClasses` is the case `K_v = ℚ_p`, `p` odd, for the lattice spanned by an orthogonal basis of unit norms of rank at least two; this target is the statement over any nondyadic local field and any unimodular lattice, whose image `R×K×²` is the group of unit square classes.
*Needs:* 2.4.5 `ProperSpinorGenus.orbit`, QuadraticFormInvariants Layer 6.

2.4.3. Prove that local spinor norms of an adelic proper isometry assemble to an idele square class: almost all coordinates are units since its components stabilize unimodular local lattices.
(Source: Schulze-Pillot2021v2, §9.2, Definition/Lemma 9.20, printed p.127.)
Tau Ceti's `OrthogonalCompactOpens.adelicSpinorNorm`, with its evaluation rule `adelicSpinorNorm_apply` and its kernel `adelicSpinorKernel`, is the adelic spinor norm for `K = ℚ`; this target is its number-field form, with the reference subgroups given by the unimodular stabilizers of 2.4.2.
*Needs:* 2.4.2, AdelicAlgebraicGroups AA.1.

2.4.4. Prove that in the proper genus, φL belongs to the proper spinor genus of L exactly when θ(φ) lies in θ(SO(K))θ(SO(A;L)); proper spinor genera correspond to the quotient of the actual adelic spinor-norm image by this product.
(Source: Schulze-Pillot2021v2, §9.2, Theorem 9.21 and full proof, printed p.127.)
*Needs:* 2.4.3, 2.4 `ProperSpinorGenus.orbit`.

Define `ProperSpinorGenus.orbit` (2.4.5): for nondegenerate q in characteristic different from 2, proper spinor genus is the orbit of an integral lattice under SO(q)(K) times the image of `Spin(q)(A_f)→SO(q)(A_f)`, acting on its finite adelic completion. Proper genus uses SO instead of O. Their forgetful maps to ordinary genus are separate.
Use the actual local-field image of the spin covering; no blanket surjectivity on local rational points. The definition uses the image of the spin covering at each finite place as it stands, dyadic places included; no table of local images is needed to state it (Tau Ceti computes the images over a nonarchimedean local field with `2 ≠ 0` and over `ℝ`: `spinorNorm_surjective_iff_not_anisotropic_of_finrank_eq_two`, `spinorNorm_surjective_of_three_le_finrank`, `spinorNorm_eq_one_of_posDef`, `spinorNorm_eq_one_of_negDef` and `spinorNorm_surjective_of_indefinite`).
The basic theory includes use of global SO and the finite adelic spin image; Orbit relation is reflexive, symmetric and transitive; forgetting orientation and the spin-image restriction.
(Source: Schulze-Pillot2021v2, §9.2, Definitions 9.9,9.13 and Remark 9.14, printed pp.124–126.)
This variant takes the spin image at each finite place of a number field, rather than only over `ℚ`; no surjectivity of `Spin → SO` on local points is assumed.
*Needs:* 2.4.1 `IntegralGenus.localIsometry`, RepresentationTheory/SpinRepresentations Layer 2, Tau Ceti `CliffordAlgebra.range_spinToSpecialOrthogonal_eq_ker_spinorNorm` and `OrthogonalCompactOpens.finiteAdelicSpinToSpecialOrthogonal`, AdelicAlgebraicGroups AA.1.
**Checks.**

- For q=xy, `τ_(1,1)τ_(1,2)=diag(2,1/2)` has spinor norm [2]; over Q₂ this is not in the spin image.
- Over Q₃ the same diag(2,1/2) stabilizes Z₃² and has nonsquare unit norm [2], so the integral stabilizer image is nontrivial.
- In rank one SO is trivial and its spinor orbit fixes the lattice.

2.4.6. Prove that every integral stabilizer has an element of determinant −1, and that an ordinary genus is a single proper genus. Let R be a discrete valuation ring whose fraction field has characteristic different from 2, and L a lattice of positive rank on a nondegenerate quadratic space (V,q), with polar form `B(x,y)=q(x+y)−q(x)−q(y)`. Choose `v ∈ L` with `q(v) ≠ 0` of least valuation among the nonzero values of q on L; it exists because q is not identically zero on L and these valuations are bounded below. Every value of q on L lies in `q(v)R`, hence so does `B(v,x)` for `x ∈ L`, and the reflection `s_v(x)=x−(B(v,x)/q(v))v` maps L to itself; it is an involutive isometry with determinant −1. No division by 2 occurs and neither maximality nor a nondyadic residue field is assumed. Over a number ring, composing a local ordinary isometry at each finite place with such a reflection of the local lattice gives a proper one (the identity where the two completions coincide), so for nondegenerate q of positive rank the ordinary genus of 2.4.1 is one orbit of `SO(q)(A_f)`, a single proper genus. Ordinary and proper classes and their stabilizer weights stay distinct (3.3.6).
(Source: deduction from the reflection formula; it supplies the identification of the `O`-genus with an `SO`-genus that Kirschmer2013, Proposition 3.2 and Theorem 3.3, pp.3–4, and Gan–Hanke–Yu §7, (7.1), printed pp.118–119, use when they compute the ordinary mass through `SO`.)
*Needs:* 2.2 localisation, 2.4 `IntegralGenus.localIsometry`, 2.4 `ProperSpinorGenus.orbit`.
**Checks.**

- Over `ℤ₂` with `q=xy`, the vector `v=(1,1)` has unit value and `B(v,(a,b))=a+b`, so `s_v(a,b)=(−b,−a)`, an integral isometry of determinant −1 at a dyadic place.
- On the same lattice, `v=(1,2)` has `q(v)=2` and `B(v,(0,1))=1`, so its reflection sends `(0,1)` to `(−1/2,0)`: the least-valuation choice is load-bearing. The isotropic `(1,0)` gives no reflection at all.
- In rank zero `O(L)=SO(L)` is trivial and has no element of determinant −1, so positive rank is essential.

2.4.7. Prove Shimura's theorem on the special genera of hermitian lattices. Let K be a number field and E/K a quadratic field extension with its nontrivial automorphism `x ↦ x̄`; a hermitian space `(V, h)` over E of dimension n, its lattices L and their completions `L_v` at the finite places v of K are those of 2.7.4 (with `F₀ = K` and `F = E`), and `U(V)`, `SU(V)`, the norm-one torus `U(1)` of `E/K` and `det : U(V) → U(1)` are the groups of ReductiveGroups 9D.1. Let `U(L_v)` be the stabilizer of `L_v` in `U(V)(K_v)` and `K_L = ∏_v U(L_v) ⊂ U(V)(𝔸_f)`. The genus of L is the set of lattices `gL` (2.2.6) with `g ∈ U(V)(𝔸_f)`, that is of the lattices M with `M_v = g_vL_v`, `g_v ∈ U(V)(K_v)`, at every finite v; the class of L is the set of the `γL` with `γ ∈ U(V)(K)`. Two lattices M, M′ of the genus of L lie in the same special genus if `M′ = γsM` with `γ ∈ U(V)(K)` and `s ∈ SU(V)(𝔸_f)`. Prove:
(a) if `n ≥ 1`, `det` induces a bijection from the set of special genera in the genus of L to `U(1)(K)\U(1)(𝔸_f)/det(K_L)`, a finite group; for `n = 0` the genus is one special genus;
(b) if `n ≥ 2` and `SU(V)(K_v)` is noncompact for some archimedean place v, every special genus is a single class;
(c) if `n ≥ 2` and w is a finite place at which `SU(V)(K_w)` is noncompact, every class in the special genus of L contains a lattice M with `M_v = L_v` at every finite `v ≠ w`.
The proof: (a) for `n ≥ 1`, `det : U(V)(𝔸_f) → U(1)(𝔸_f)` is onto with kernel `SU(V)(𝔸_f)`, and `det U(V)(K) = U(1)(K)`: for a vector x with `h(x, x) ≠ 0` (2.9.3a(a)) and `λ ∈ U(1)`, the isometry acting by λ on `Ex` and trivially on its orthogonal complement has determinant λ; at almost all v, `det U(L_v) = U(1)(O_{K_v})` through the same isometries for a vector x of `L_v` with `h(x, x)` a unit; `det(K_L)` is open, so the finiteness is class-number finiteness for `U(1)`. (b), (c): strong approximation (AdelicAlgebraicGroups AA.4.2, *strong-approximation-sufficiency*) for `SU(V)`. It is simply connected and becomes `SL_n` over an algebraic closure of K (ReductiveGroups 9D.1), and `SL_n` is almost simple for `n ≥ 2`, its root system `A_{n−1}` being irreducible; so `SU(V)` is absolutely almost simple. Take S the set of archimedean places in (b), and the archimedean places together with w in (c); `∏_{v∈S} SU(V)(K_v)` is noncompact by hypothesis.
(Source: Shimura 1964, Theorems 5.24 and 5.27; Kirschmer 2016, Theorem 5.4.14, p. 89, where the bijection of (a) is stated in ideal-theoretic form, and Corollary 5.1.4, for (b) and (c), from Kneser's strong approximation.)
*Needs:* 2.2.6, 2.7.4, 2.9.3a; ReductiveGroups 9D.1; AdelicAlgebraicGroups AA.1, AA.3.4 (*class-number-finite*), AA.4.2 (*strong-approximation-sufficiency*).
**Checks.**

- For `n = 1`, `SU(V)` is trivial, special genera are classes, and (a) describes the classes in the genus of L by `U(1)(K)\U(1)(𝔸_f)/det(K_L)`.
- `n = 0` is excluded from the bijection: for `V = L = 0` there is one special genus and `det(K_L) = {1}`, while `U(1)(K)\U(1)(𝔸_f)` is uncountable (for `E = ℚ(i)`, `U(1)(ℚ)` is countable and `U(1)(𝔸_f)` is not); `det` is then not onto `U(1)(𝔸_f)`.

2.4.8. Prove Kneser's neighbour method for hermitian lattices. In the setting of 2.4.7, let w be a finite place of K, split or unramified in E, at which `L_w` is unimodular (2.7.4). A lattice M of V is a w-neighbour of L if `M_v = L_v` at every finite `v ≠ w`, `M_w` lies in the `U(V)(K_w)`-orbit of `L_w`, and `L_w/(L_w ∩ M_w)` is a simple `O_{E_w}`-module (for a nonsplit w this is the 𝔓-neighbour of Kirschmer 2016, Definition 5.2.1; at a split w it is a neighbour for one of the two primes of `O_E` above w). Prove:
(a) any two lattices in the `U(V)(K_w)`-orbit of `L_w` are joined by a finite chain in which each lattice is a neighbour of the next;
(b) if `n ≥ 2`, every class of the special genus of L (2.4.7) contains a lattice reached from L by a finite chain of w-neighbours.
The proof: (a) the orbit of `L_w` is the set of unimodular lattices of `V_w` (2.7.6(a)), and the chain lowers the index of the intersection one step at a time. For unimodular `Λ ≠ Λ′` in `V_w`, `Λ′ ⊄ Λ` (otherwise `Λ = Λ^∨ ⊆ Λ′^∨ = Λ′`), so `(Λ′ + Λ)/Λ` has a simple submodule; it gives a prime 𝔓 of `O_{E_w}` and `x ∈ Λ′ ∖ Λ` with `𝔓x ⊆ Λ`, and `h(x, x)` is integral because `Λ′` is. The lattice `Λ(x) = {y ∈ Λ : h(x, y) ∈ O_{E_w}} + O_{E_w}x` is integral; `Λ ∩ Λ(x) = {y ∈ Λ : h(x, y) ∈ O_{E_w}}` has index `N𝔓` in Λ (`y ↦ h(x, y)` maps Λ onto `𝔓̄^{−1}/O_{E_w}`) and in `Λ(x)` (`O_{E_w}x ∩ Λ = 𝔓x`), so `Λ(x)` is unimodular and a neighbour of Λ; and `Λ′ ∩ Λ(x) = (Λ′ ∩ Λ) + O_{E_w}x` contains `Λ′ ∩ Λ` with a simple quotient. Induct on the length of `Λ′/(Λ′ ∩ Λ)`. (b) At these places and for `n ≥ 2`, `SU(V)(K_w)` is noncompact: it is `SL_n(K_w)` at a split place, and at an unramified place `V_w ≅ ⟨1, …, 1⟩` (2.7.6(a), (d)) and `⟨1, 1⟩ ≅ ℍ` (2.12.1), because −1 is a unit, hence a norm; then 2.4.7(c) and (a).
(Source: Kneser 1957; Kirschmer 2016, Definition 5.2.1 and Propositions 5.2.4, 5.2.5 and 5.2.7, pp. 75–77, whose proofs lower the index of the intersection one step at a time, and Corollary 5.2.8, p. 77, for (b), from Theorem 5.1.3; Hoffmann 1991; Schiemann 1998.)
*Needs:* 2.4.7, 2.7.4, 2.7.6, 2.12.1.
**Checks.**

- For split w, `L_w = (Λ, Λ^*)` (2.7.6(a)), and the neighbours of `L_w` are the `(Λ′, Λ′^*)` with `Λ′ ⊂ Λ` of colength one or `Λ′ ⊃ Λ` of colength one: Kneser's neighbours for `GL_n`. For `Λ′` in relative position `(1, −1)`, `Λ/(Λ ∩ Λ′)` has length one but `L_w/(L_w ∩ M_w)` has length two.

### 2.5 Invariant factors over a discrete valuation ring

2.5.1. Prove that for an integral nondegenerate rank-n lattice over a DVR, L∨/L is a finitely generated torsion module of finite length, killed by some `π^a`, and generated by at most n elements. It is finite as a set only when the residue field is finite; this includes the local-number-field setting of Li–Zhang. The algebraic statement also applies to infinite residue fields.
(Source: Li–Zhang2019v3, §1.7, printed p.8.)
*Needs:* 2.7 `IntegralHermitianLattice.dual`.

2.5.2. Prove `HermitianLatticeInvariants.exists_of_primary`: the primary torsion cited decomposes L∨/L into `O_F/(π^a_i)`; remove zero summands, order the exponents and pad with zeros to exactly n entries.
(Source: Li–Zhang2019v3, §1.7, printed p.8.)
*Needs:* Mathlib `Module.torsion_by_prime_power_decomposition`, 2.5.1.
**Checks.**

- The zero module has the all-zero tuple, including the empty tuple when n=0.
- A cyclic module `R/(π^a)` with a>0 has one positive exponent and n−1 padded zeros.
- The module `R/(π) ⊕ R/(π²)` needs two generators; it cannot be encoded by a length-one tuple.

2.5.3. Prove that for exponents `a_i` and m≥1, dimension over the residue field of `π^(m−1)M/π^m M` is `#{i:a_i≥m}`.
(Source: Li–Zhang2019v3, §1.7, printed p.8.)
*Needs:* 2.5.2.

2.5.4. Prove that two ordered length-n exponent tuples defining the same finite-length DVR module coincide, including padded zeros.
(Source: Li–Zhang2019v3, §1.7, printed p.8.)
*Needs:* 2.5.3.

2.5.5. Prove that replacing π by uπ, u a unit, preserves the ordered exponent tuple and every type/length invariant.
(Source: Li–Zhang2019v3, §1.7, printed p.8.)
*Needs:* 2.5.4.

2.5.6. Prove `HermitianLatticeInvariants.length_eq` and `HermitianLatticeInvariants.card_eq`: for finite residue field of size Q, `length(M)=Σa_i` and `#M=Q^(Σa_i)`. For an unramified quadratic `O_F/O_F0` extension Q=q², giving `q^(2Σa_i)`.
(Source: Li–Zhang2019v3, §1.7, printed p.8.)
*Needs:* 2.5.3.
**Checks.**

- A self-dual lattice has zero dual quotient, exponent sum zero and quotient cardinality one.
- Over an unramified quadratic extension with base residue cardinality q, a single exponent one contributes q² elements.
- For an infinite residue field, finite length does not imply finite set cardinality; the cardinality formula assumes the residue field finite.

2.5.7. Define the index of two lattices over a discrete valuation ring. Let R be a DVR with uniformizer π, normalized valuation v and fraction field K, V a finite-dimensional K-space, and call a finitely generated R-submodule of V spanning V a lattice; lengths are lengths of R-modules. For lattices A, B ⊆ V put `idx(A, B) = length(A/D) − length(B/D)` for a lattice `D ⊆ A ∩ B`. Prove that this integer does not depend on D; that `idx(A, B) = length(A/B)` when `B ⊆ A`; that `idx(A, B) + idx(B, C) = idx(A, C)` for any three lattices, with no inclusion among them, so that `idx(B, A) = −idx(A, B)`; and that `idx(A, gA) = v(det g)` for `g ∈ GL_K(V)`. `idx(A, B)` is the valuation of Voight's R-index, `[A : B]_R = π^{idx(A, B)}R`.
The proof: for lattices `D′ ⊆ D ⊆ A ∩ B`, `length(A/D′) = length(A/D) + length(D/D′)` and likewise for B, so the difference does not change, and two lattices inside `A ∩ B` contain their intersection, which is a lattice because `π^N A ⊆ B` for large N. Additivity: compute the three indices with one lattice `D ⊆ A ∩ B ∩ C`. For `idx(A, gA)`, the Smith normal form applied to `π^N gA ⊆ A` gives a basis `u_i` of A with `gA = ⊕ π^{c_i} R u_i`; the bases `(g u_i)` and `(π^{c_i} u_i)` of gA differ by an element of `GL_n(R)`, `n = dim V`, so `v(det g) = Σ c_i`, which is `idx(A, gA)` computed with `D = π^N A` for N large.
(Source: The Stacks Project, Commutative Algebra, §10.121 *Orders of vanishing*, Definition 10.121.5 and Lemmas 10.121.6 and 10.121.7; tags 02MG, 02MH and 02MI; Voight2026, Definition 9.6.1 and Lemma 9.6.4, printed pp.143–144.)
*Needs:* Mathlib `Module.length`, `Submodule.exists_smith_normal_form_of_le`.
**Checks.**

- In V = K, `idx(R, πR) = 1 = v(det π)` and `idx(R, π^(−1)R) = −1`.
- Additivity without inclusions: in `V = K²`, `A = R²`, `B = R(1,0) ⊕ π²R(0,1)` and `C = π^(−1)R(1,0) ⊕ πR(0,1)` give `idx(A, B) = 2`, `idx(B, C) = −2` and `idx(A, C) = 0`, computed through `A ∩ C = R(1,0) ⊕ πR(0,1)`, although neither of A and C contains the other.

### 2.6 Atomic forms over a local principal ideal domain

Define `IsAtomicIntegralQuadraticForm` (2.6.1): Over a DVR R with valuation v and uniformizer π, an atomic quadratic form is either ⟨a⟩ with a a unit, or, when 2 is not a unit, a binary [a,b,c] satisfying v(b)<v(2a)≤v(2c) and at least one of a,b a unit. These are integral quadratic maps; the polar pairing is not divided by two.
Valuation may take infinity for zero; the stated strict inequality excludes the unwanted zero terms. The field case of the source’s trivial-valuation convention is outside this DVR predicate; no assumption on the characteristic or the residue characteristic is made.
The basic theory includes the exact unary or dyadic binary valuation predicate; Unary atomic forms have unit coefficient; the binary case includes 2 nonunit and all valuation inequalities.
(Source: Voight2026, Definition 9.8.1 and Example 9.8.2, printed p.147.)
*Needs:* Mathlib `QuadraticMap`, `IsDiscreteValuationRing.addVal`.
**Checks.**

- Over Z₂ the hyperbolic quadratic form xy is an atomic binary form.
- Over a ring with 2 invertible only the rank-one unit case occurs.
- The zero-dimensional quadratic form is not an atomic unary or binary block; zero blocks in a normalization require the separate infinity-exponent convention.

2.6.2. Over a DVR R with fraction field K, let T be the integral polar pairing of q on a finite projective R-module M. If v∈M, T(v,v)≠0 and T(v,M)⊆T(v,v)R, prove `M=Rv⊕v^⊥` integrally and orthogonally. The projection onto Rv is x↦(T(v,x)/T(v,v))v, with the ratio taken in K and lying in R by the hypothesis.
(Source: Voight2012v2, §3, proof of correctness of Algorithm 3.12, unary orthogonal-complement identity, printed p.13.)
*Needs:* 2.6.1 `IsAtomicIntegralQuadraticForm`, integral polar pairings and finite-projective modules.

2.6.3. Over a DVR with valuation extended by v(0)=∞, let A,B,C∈R with B≠0 and v(A),v(C)>v(B). Prove that d=AC−B² is nonzero with v(d)=2v(B).
(Source: Voight2012v2, §3, proof of correctness of Algorithm 3.12, determinant identity, printed p.13.)
*Needs:* the DVR valuation and its strict ultrametric equality.

2.6.4. With R, M, q and T as in 2.6.2 and the coefficient hypotheses of 2.6.3, let v₁,v₂∈M have polar matrix [[A,B],[B,C]], and assume T(v₁,M),T(v₂,M)⊆BR. Prove the integral orthogonal decomposition `M=(Rv₁⊕Rv₂)⊕(Rv₁+Rv₂)^⊥`. For x∈M the two coefficients (B T(v₂,x)−C T(v₁,x))/d and (B T(v₁,x)−A T(v₂,x))/d lie in R, and adding these multiples of v₁,v₂ to x gives its orthogonal projection to the complement. This is a splitting identity for the given plane.
(Source: Voight2012v2, §3, proof of correctness of Algorithm 3.12, binary orthogonal-complement identities, printed p.13.)
*Needs:* 2.6.3 and the integral polar pairing of 2.6.2.

2.6.10. For the binary form [a,b,c], prove the integral isometry to ⟨a,c−b²/(4a)⟩ in the basis `(e₁,e₂−(b/(2a))e₁)`. Require `a≠0`, `2≠0`, and `b/(2a)∈R`, the integrality condition for this basis change; the second diagonal entry is `c−b²/(4a)`. The printed plus signs in Example 3.14 are incorrect.
(Source: Voight2012v2, §3, Algorithm 3.12, correctness proof, printed pp.12–14.)
*Needs:* 2.6.2.

2.6.11. Prove `atomic_normal_form`: every integral quadratic form on a finite projective module over a DVR, of any characteristic, admits an integral basis giving an orthogonal sum of scaled atomic unary/binary blocks `π^{e₁}Q₁⊥…⊥π^{e_s}Q_s`, with ordered finite exponents `0≤e₁≤…≤e_s` and separate rank-one zero blocks, represented by the infinity-exponent convention. Uniqueness is not asserted. Prove existence by induction on rank using the integral orthogonal-complement identities. Finite projective modules over a DVR are free. If the polar pairing vanishes on the remaining summand, then `2q = 0` there: when `2 ≠ 0` in R this forces q=0, and when R has characteristic two q is additive with `q(rx)=r²q(x)`, so `q(Σ x_i e_i)=Σ q(e_i) x_i²` in every basis and each nonzero `q(e_i)` is a power of π times a unit, a scaled unary atomic block. At dyadic DVRs the binary blocks are retained.
(Source: Voight2026, Proposition 9.8.4 and proof reference, printed pp.147–148.)
*Needs:* 2.6.1 `IsAtomicIntegralQuadraticForm`, 2.6.2–2.6.4, finite-projective freeness over a DVR and induction on rank.
**Checks.**

- The binary hyperbolic dyadic block xy is atomic and has no integral orthogonal decomposition into unary forms.
- The zero quadratic map on a rank-r module gives r separate zero blocks; at rank zero the sum is empty.
- When 2 is a unit, x²+πy² has the unary presentation with exponents 0 and 1; no binary atomic block occurs.
- Over `𝔽₂[[t]]`, `x²+ty²` has zero polar pairing and is the normalized form `⟨1⟩ ⊥ t⟨1⟩` with exponents 0 and 1, so characteristic two needs no separate hypothesis.

### 2.7 Hermitian lattices

Define `IntegralHermitianLattice.ofCarrier` (2.7.1): let K be a field with involution, R⊂K a stable integral subring and V a finite K-space. A hermitian integral lattice consists of L:Submodule R V, Submodule.IsFullLattice K L and a sesquilinear H, conjugate-linear in its first argument and linear in its second, with H(y,x)=star H(x,y) and H(L,L)⊆R. Generic nondegeneracy is distinct from integral self-duality.
Commutative K/R in this declaration; the quaternionic right-module variant is a separate target. For Li–Zhang density the extension is unramified quadratic F/F₀ and F₀ has characteristic different from 2; dyadic residue fields are allowed in §3 except its explicitly geometric branch.
The basic theory includes bundling the full finite submodule and actual integral star-sesquilinear form; the R-submodule, with its IsFullLattice certificate; for fixed H, equality of carriers identifies bundled lattice data; Transport along a hermitian isometry; identity and composition laws.
(Source: Li–Zhang2019v3, §1.7, physical p.8; §3 hypotheses, physical p.15.)
*Needs:* Mathlib `Submodule.IsFullLattice`, `LinearMap.IsSymm`, `LinearMap.Nondegenerate`.
**Checks.**

- For rank one over an unramified quadratic extension, H(x,y)=star(x)y on `O_F` is integral and self-dual.
- Replacing conjugate transpose by ordinary transpose on the complex vector (i) changes its Gram value from 1 to −1.
- An integral hermitian lattice with nonunit Gram determinant is nondegenerate over F but not self-dual over `O_F`.

Construct `IntegralHermitianLattice.dual` (2.7.2): for a nondegenerate integral hermitian lattice L in V, define L∨={x∈V : H(x,L)⊆R}; under the stable involution this equals the right-dual condition H(L,x)⊆R. This is a full finite R-lattice over a Dedekind domain; integrality is equivalent to L⊆L∨. Self-duality means equality, not just equality of generic spans.
R is Dedekind and stable under the involution; H is nondegenerate on the generic fibre. No finiteness of residue fields is needed until cardinalities are used.
The basic theory includes the submodule defined by integral pairings; Membership is equivalent to all pairings with L lying in R; the double dual equals L under the stated Dedekind/nondegeneracy hypotheses; Integrality is exactly L⊆L∨.
(Source: Li–Zhang2019v3, §1.7, physical pp.8–9.)
*Needs:* 2.7.1 `IntegralHermitianLattice.ofCarrier`, 2.2.5.
**Checks.**

- For rank-one Gram `π^a` over an unramified extension, the dual of `O_F e` is `π^−a O_F e`.
- The Gram-1 lattice is self-dual; Gram-π lattice is integral but not self-dual.
- The zero-dimensional lattice equals its dual and has zero discriminant length.

Construct `HermitianLatticeInvariants.ofDualQuotient` (2.7.3): for an integral nondegenerate `O_F`-hermitian lattice L of rank n over a DVR, attach the unique ordered `a₁≤…≤a_n` with `a_i≥0` and `L∨/L≅⊕O_F/π^{a_i}`; define `val(L)=Σa_i` and `t(L)=#{i:a_i>0}`. Vertex means `a_i∈{0,1}`; self-dual means all `a_i=0`.
The invariant-factor carrier is defined for any principal ideal domain `R` with an element `π` and any module `M`; the discrete-valuation-ring, uniformiser and torsion hypotheses belong to the theorems.
The quotient is measured by `O_F`-length; q is the size of the residue field of F₀ when F/F₀ is unramified quadratic. `A_i=0` contributes the zero summand; n=0 has length/type 0.
The basic theory includes the ordered DVR elementary-divisor exponents; sum of the exponents, equal to `O_F-length`; number of positive exponents; self-duality iff valuation is zero; vertex iff every exponent is 0 or 1.
(Source: Li–Zhang2019v3, §1.7, physical p.8.)
*Needs:* 2.7.2 `IntegralHermitianLattice.dual`, 2.5.2, 2.5.4, 2.5.5, 2.5.6.
**Checks.**

- Rank one with Gram π³ has val=3 and type=1; it is not a vertex lattice.
- Invariants (0,1,1) give val=2, type=2 and a vertex lattice.
- The cardinality of L∨/L is `q^{2 val(L)}` in an unramified quadratic extension, not `q^{val(L)}`.

2.7.4. Dual, scale, norm and volume of a hermitian lattice.

*Setting for 2.7.4–2.7.7.* `F₀` is a number field or a nonarchimedean local field of characteristic zero, and F is a quadratic field extension of `F₀` with its nontrivial automorphism `x ↦ x̄` (the star of 2.7.1), or, when `F₀` is local, the split algebra `F₀ × F₀` with the exchange of the two factors as `x ↦ x̄`. `O_F` is the integral closure of `O_{F₀}` in F, `N` and `Tr` are the norm and the trace to `F₀`, and `𝔇` is the different of `F/F₀` (`𝔇 = O_F` when F is split). When `F₀` is local, π is a uniformizer of `F₀` and q the size of its residue field `k_{F₀}`; if F is a field, `𝔓` is the maximal ideal of `O_F` and `π_F` a uniformizer of F, chosen with `π̄_F = −π_F` when `F/F₀` is ramified and q is odd; if F is split, `𝔓` stands for `πO_F`. A hermitian space is a free F-module V of rank n with a nondegenerate form `H : V × V → F`, conjugate-linear in the first argument and linear in the second, with `H(y, x) = H(x, y)‾`. When F is split, `V = V₁ × V₂` along the two factors and `H((x₁, x₂), (y₁, y₂)) = (⟨y₁, x₂⟩, ⟨x₁, y₂⟩)` for a perfect `F₀`-bilinear pairing `⟨ , ⟩ : V₁ × V₂ → F₀`. `U(V)` is the group of isometries of V onto itself. A lattice in V is a finitely generated `O_F`-submodule spanning V; no integrality is assumed. When F is split, a lattice is a pair `(Λ₁, Λ₂)` of `O_{F₀}`-lattices in `V₁` and `V₂`.

For a lattice `L ⊆ V` define the dual `L^∨ = {x ∈ V : H(x, L) ⊆ O_F}`; the scale `𝔰(L)`, the `O_F`-submodule of F generated by `H(L, L)`; the norm `𝔫(L)`, the `O_{F₀}`-submodule of `F₀` generated by the `H(x, x)`, `x ∈ L`; and the volume `𝔳(L)`, the `O_{F₀}`-submodule of `F₀` generated by the Gram determinants `det(H(x_i, x_j))` of the families `x₁, …, x_n` in L (Kirschmer's volume is the `O_F`-ideal `𝔳(L)O_F`, the index ideal of L in `L^∨`). L is integral if `𝔰(L) ⊆ O_F`, `𝔄`-modular for a fractional ideal `𝔄 = 𝔄̄` of `O_F` if `L^∨ = 𝔄^(−1)L`, and unimodular if `L^∨ = L`. Prove that `L^∨` is a lattice; that `𝔰(L)` is a fractional `O_F`-ideal with `𝔰(L)‾ = 𝔰(L)`, and `𝔫(L)` and `𝔳(L)` are fractional `O_{F₀}`-ideals; that if `L = ⊕ 𝔞_i x_i` for fractional ideals `𝔞_i` of `O_F` and a basis `x_i` of V with Gram matrix G, then `𝔳(L) = N(∏ 𝔞_i)·det G`, so that over a local `F₀` the volume is generated by the Gram determinant of any `O_F`-basis of L; and that over a number field, localization at a maximal ideal of `O_{F₀}` and completion at a finite place v, with `F_v = F ⊗_{F₀} F_{0,v}` a field or split, commute with duals, scales, norms and volumes. When F is a field and L is integral, `L^∨` is the dual of 2.7.2 and `(L, H|_L)` is an `IntegralHermitianLattice` of 2.7.1.
The proof: a change of basis by g multiplies a Gram determinant by `N(det g)` (2.9.2), a unit when g has entries in `O_F` and unit determinant, so the local generator of `𝔳(L)` is well defined; `𝔰(L)‾ = 𝔰(L)` because `H(y, x) = H(x, y)‾`; 2.2.3–2.2.5 concern lattices in a vector space and use no form, and the compatibility with duals, scales, norms and volumes is checked on local bases.
(Source: Kirschmer 2016, Definition 2.3.3, p. 18; O'Meara 1963, §82, for the quadratic model.)
*Needs:* 2.2 `IntegralQuadraticLattice.localize`, 2.2.3, 2.2.4, 2.2.5, 2.7.1, 2.7.2, 2.9.2; Mathlib `Submodule.IsFullLattice`, `Algebra.trace`, `Algebra.norm`.
**Checks.**

- Over `ℚ₂(i)/ℚ₂` (ramified, dyadic) the hyperbolic plane `L = O_F e ⊕ O_F f`, with `H(e, f) = 1` and `H(e, e) = H(f, f) = 0`, has scale `O_F` and norm `Tr(O_F) = 2ℤ₂`, strictly smaller than `𝔰(L) ∩ ℚ₂ = ℤ₂`; over the unramified `ℚ₂(√−3)/ℚ₂` the same plane has norm `ℤ₂`.
- If `F/F₀` is unramified, `L = O_F e` with `H(e, e) = π` has `L^∨ = π^(−1)L` and `𝔳(L) = πO_{F₀}`: it is `πO_F`-modular, not unimodular.

2.7.5. Prove the existence of Jordan splittings. In the setting of 2.7.4 with `F₀` local, let L be a lattice in a hermitian space V.
(a) For every F (split, unramified, or ramified with q odd or even), `L = L₁ ⊥ ⋯ ⊥ L_m` with `L_i` a `𝔓^{a_i}`-modular lattice and `a₁ < ⋯ < a_m`.
(b) The Jordan type of L, the sequence of pairs `(rank L_i, a_i)`, does not depend on the splitting.
(c) If `F/F₀` is ramified and q is odd, a `𝔓^a`-modular lattice with a odd is an orthogonal sum of planes `O_F e ⊕ O_F f` with `H(e, e) = H(f, f) = 0` and `H(e, f) = π_F^a`, hence of even rank, and one with a even is `π_F^(a/2) L₀` with `L₀` unimodular.
(d) If `F/F₀` is ramified and q is even, L is an orthogonal sum of modular lattices of rank one or two.
The proof: choose x, y in L with `H(x, y)` generating `𝔰(L)`; if some `H(x, x)` generates it, split off `O_F x`, otherwise split off the plane spanned by x and y; induct, which gives an orthogonal sum of modular lattices of rank one or two, and group the summands of equal scale. Invariance of the type from the dimensions of `𝔓^j L^∨ ∩ L` modulo `𝔓`, as for quadratic lattices (O'Meara 1963, §91). (c): for a odd, `π̄_F^a = −π_F^a`, so `π_F^(−a)H` reduces to a nondegenerate alternating form on `L/𝔓L`, whose symplectic basis lifts; for a even, `L₀ = π_F^(−a/2)L` is unimodular because `(cL)^∨ = c̄^(−1)L^∨` for `c ∈ F^×`.
(Source: Kirschmer 2016, Algorithm 3.3.2 and Theorem 3.3.3, pp. 31–32, for (a), (b) and (d), and Proposition 3.3.5 (3), (5), pp. 32–33, for (c); Jacobowitz 1962; O'Meara 1963, §91, for the quadratic model.)
*Needs:* 2.7.4; 2.5.2, 2.5.4, 2.7.3.
**Checks.**

- In the unramified case the invariant factors of 2.7.3 of an integral L are read off its Jordan type: a `π^a O_F`-modular component of rank r contributes r factors a.
- If `F/F₀` is ramified and q is odd, there is no `𝔓`-modular lattice of rank one: `H(x, x) ∈ F₀` has even `𝔓`-valuation.
- Over `ℚ₂(i)`, the unimodular plane `O_F e ⊕ O_F f` with `H(e, f) = 1` and `H(e, e) = H(f, f) = 0` does not split into lines: a modular line `O_F x` would need `H(x, x)` to generate `𝔰(L) = O_F`, while every `H(x, x)` lies in `𝔫(L) = 2ℤ₂`.

2.7.6. Prove the classification of unimodular lattices. In the setting of 2.7.4 with `F₀` local, let V be a hermitian space.
(a) If F is split, V contains a unimodular lattice; if `F/F₀` is unramified, V contains one if and only if `det V` has even valuation (this is well defined, `N(F^×)` being the elements of even valuation). In both cases any two unimodular lattices in V are conjugate under `U(V)`.
(b) If `F/F₀` is ramified and q is odd, V contains unimodular lattices, and any two of them are conjugate under `U(V)`. For a unimodular L, H modulo `𝔓` is a nondegenerate symmetric bilinear form on `L/𝔓L` over `k_{F₀}`, the residue form of L.
(c) If `F/F₀` is unramified, two lattices in V are conjugate under `U(V)` if and only if they have the same Jordan type (2.7.5).
(d) In the cases of (a) and (b), a unimodular lattice has an orthogonal basis `x_i` with `H(x_i, x_i) ∈ O_{F₀}^×`.
The proof: (a) when F is split, `(Λ, Λ^*)` is unimodular for every lattice `Λ ⊂ V₁`, with `Λ^*` the dual of Λ for `⟨ , ⟩`, and every unimodular lattice has this form; dual bases `u_i`, `u_i^*` give the orthogonal basis `x_i = (u_i, u_i^*)` with `H(x_i, x_i) = 1`, and an element g of `GL(V₁)`, acting on `V₂` by the inverse of its transpose for `⟨ , ⟩`, with `gΛ = Λ′` is an isometry carrying `(Λ, Λ^*)` to `(Λ′, Λ′^*)`. When `F/F₀` is unramified, a unimodular lattice has a unit Gram determinant, so `det V` has even valuation; it contains a vector x with `H(x, x)` a unit, since otherwise `Tr H(L, L) ⊆ πO_{F₀}` and the perfect trace pairing of the unramified `O_F` forces `𝔰(L) ⊆ 𝔓`; split off `O_F x` and induct; units of `O_{F₀}` are norms, so the diagonal entries can be made 1, and two such bases differ by an element of `U(V)`. Conversely, if `det V` has even valuation it is the class of a unit, which is a norm, and 2.12.3 gives `V ≅ ⟨1, …, 1⟩ ⊇ O_F^n` (the notation of 2.9.3a). (b) every class of `F₀^×/N(F^×)` contains a unit, since `N(π_F)` has odd valuation; split off unit vectors as in (a), using that 2 is a unit. Uniqueness: two diagonal unit Gram matrices of V have determinants in the same class modulo norms, and a unit is a norm from the ramified F if and only if its residue is a square, so the residue forms have the same rank and discriminant and are isometric over `k_{F₀}` (q odd); lift a residue isometry to a change of basis of L, after which the Gram matrix is congruent modulo `𝔓` to the other diagonal one; Gram–Schmidt with unit pivots makes it diagonal with entries `w_i ≡ u_i mod 𝔓`, so `w_i ≡ u_i mod π`, both lying in `O_{F₀}` and `𝔓 ∩ O_{F₀}` being `πO_{F₀}`, and `w_i/u_i ∈ 1 + πO_{F₀}` is a square of `O_{F₀}^×`, hence a norm, so the lines with Gram matrices `(w_i)` and `(u_i)` are isometric. (c) a `π^a O_F`-modular component becomes unimodular after rescaling the form by `π^(−a)`, so components of the same rank and scale are isometric by (a), and lattices of the same type are isometric componentwise; an isometry between lattices spanning V is an element of `U(V)`; the converse is 2.7.5(b).
(Source: Kirschmer 2016, Theorem 3.3.3, Proposition 3.3.5 and Theorem 3.3.6, pp. 32–33; Jacobowitz 1962; Shimura 1964.)
*Needs:* 2.7.4, 2.7.5, 2.9.2, 2.12.3; ClassFieldTheory Layer 6 (`localArtinMap_unit_of_unramified`, `localArtinMap_eq_frobenius_pow_valuation`: the norms of an unramified quadratic extension).
**Checks.**

- When F is split the parity of the valuation of a Gram determinant is not an invariant of V: in the line `V = F` with `H(x, y) = x̄y`, the bases `e = (1, 1)` and `(π, 1)e` have Gram determinants 1 and `N(π, 1) = π`, and V contains the unimodular `(O_{F₀}, O_{F₀})` in either description.
- Over `ℚ₃(√−3)`, the lattices `O_F²` with Gram matrices `diag(1, 1)` and `diag(1, 2)` are unimodular; their residue forms over `𝔽₃` are the anisotropic plane `x² + y²` and the isotropic plane `x² + 2y²`.
- If `F/F₀` is unramified, the space with Gram matrix `diag(1, π)` contains no unimodular lattice: its determinant has odd valuation.

2.7.7. Prove the structure of norm-maximal lattices. In the setting of 2.7.4, a lattice L in a hermitian space V is norm-maximal if `𝔫(L) ⊆ O_{F₀}`, that is `H(x, x) ∈ O_{F₀}` for every `x ∈ L`, and no strictly larger lattice has this property. These are the maximal lattices of Shimura 1964 and of Gan–Hanke–Yu 2001, and those of Kirschmer 2016, Definition 2.3.3 (7). Prove:
(a) every lattice with `𝔫(L) ⊆ O_{F₀}`, in particular every integral lattice, lies in a norm-maximal lattice; over a number field, L is norm-maximal if and only if its completion at every finite place is;
(b) over a local `F₀`, any two norm-maximal lattices in V are conjugate under `U(V)`;
(c) normal forms over a local `F₀`: if F is split, or `F/F₀` is unramified and `det V` has even valuation, a norm-maximal lattice is unimodular; if `F/F₀` is unramified and `det V` has odd valuation, it is `M ⊥ N` with M unimodular of rank `n − 1` and N a `πO_F`-modular line; if `F/F₀` is ramified and q is odd, it is `L_{−1} ⊥ L₀` with `L_{−1}` `𝔓^(−1)`-modular and `L₀` unimodular with anisotropic residue form (2.7.6(b)), of rank 1 for odd n, 0 for even n with `sgn(V) = 1`, and 2 for even n with `sgn(V) = −1` (2.12.4);
(d) over a number field, the norm-maximal lattices of V form one genus: for any two of them, L and M, there is at every finite place v an element `g_v ∈ U(V_v)` with `M_v = g_v L_v`.
The proof: (a) norm-integral overlattices of L lie in `𝔇^(−1)L^∨`, because `Tr(λH(x, y)) = H(λ̄x + y, λ̄x + y) − H(λ̄x, λ̄x) − H(y, y) ∈ O_{F₀}` for `λ ∈ O_F`, and noetherianity gives a maximal one; an integral L has `𝔫(L) ⊆ 𝔰(L) ∩ F₀ ⊆ O_{F₀}`; the local–global statement follows from 2.2.3 and 2.2.6. (b), (c) when F is split, `L = (Λ, Λ′)`: the formula for H gives `𝔰(L) = 𝔞 × 𝔞` and `𝔫(L) = 𝔞` for the ideal `𝔞 = ⟨Λ, Λ′⟩` of `O_{F₀}`, so L is norm-integral if and only if `Λ′ ⊆ Λ^*`, and then the unimodular `(Λ, Λ^*)` contains L; so L is norm-maximal if and only if it is unimodular, and any two such are conjugate (2.7.6(a)). When `F/F₀` is unramified: by 2.7.5 a norm-maximal lattice has Jordan components only of scales `O_F` and `𝔓` (replacing a `𝔓^a`-modular component `L_i` with `a ≥ 2` by `π^(−1)L_i` keeps the lattice norm-integral); a `πO_F`-modular component of rank at least two has the residue form `π^(−1)H` on `L_i/πL_i`, a nondegenerate hermitian space over `k_F/k_{F₀}`, which is isotropic because the norm of the residue extension is onto, so some `x ∈ L_i ∖ πL_i` has `H(x, x) ∈ π²O_{F₀}`, and `L + O_F π^(−1)x` is norm-integral and strictly larger; a unimodular lattice is norm-maximal because a norm-integral overlattice lies in `𝔇^(−1)L^∨ = L`; conjugacy by 2.7.6(a), (c). When `F/F₀` is ramified and q is odd: a unimodular lattice whose residue form is isotropic contains a primitive isotropic vector (Hensel), hence a plane `O_F e ⊕ O_F f` with `H(e, f) = 1` and `H(e, e) = H(f, f) = 0` that splits off, and this plane lies in the norm-integral `𝔓^(−1)`-modular `π_F^(−1)O_F e ⊕ O_F f`; so `L₀` has anisotropic residue form, of rank at most two, and its rank is fixed by n and `sgn(V)`; the `𝔓^(−1)`-modular part is determined by its rank (2.7.5(c)) and `L₀` by its rank and determinant class (2.7.6(b)). When `F/F₀` is ramified and q is even: if V is anisotropic, `{x ∈ V : H(x, x) ∈ O_{F₀}}` contains every norm-integral lattice and is a lattice, hence the only norm-maximal one; otherwise take x primitive and isotropic in a norm-maximal L; since `H(y + μx, y + μx) = H(y, y) + Tr(μH(y, x))`, `L + O_F cx` is norm-integral whenever `c·H(L, x) ⊆ 𝔇^(−1)`, so maximality and (a) give `H(L, x) = 𝔇^(−1)`; for `y ∈ L` with `H(y, x)` generating it and `μ ∈ O_F` with `Tr(μH(y, x)) = −H(y, y)`, x and `y + μx` span a `𝔇^(−1)`-modular hyperbolic plane, an orthogonal summand of L with norm-maximal complement; by induction L is r such planes, r the Witt index of V (2.12.1), plus the norm-maximal lattice of the anisotropic kernel, so two norm-maximal lattices are isometric, and an isometry between lattices spanning V is an element of `U(V)`. (d) follows from (a) and (b).
(Source: Shimura 1964, Proposition 4.13; Gan–Hanke–Yu 2001; Kirschmer 2016, Definition 2.3.3 (7), p. 18, Lemmas 3.5.2 and 3.5.3, p. 43, and Algorithm 3.5.5.)
*Needs:* 2.2.3, 2.2.6, 2.7.4, 2.7.5, 2.7.6, 2.12.1, 2.12.4.
**Checks.**

- If `F/F₀` is ramified and q is odd, `O_F e ⊕ O_F f` with `H(e, e) = H(f, f) = 0` and `H(e, f) = π_F^(−1)` has norm `Tr(𝔓^(−1)) = O_{F₀}` and scale `𝔓^(−1)`: it is norm-integral without being integral, and it contains the unimodular plane `O_F π_F e ⊕ O_F f` with index q.
- Over `ℚ₂(i)`, with `π_F = 1 + i`, `H(e, f) = 1` and `H(e, e) = H(f, f) = 0`, the lattice `π_F^(−1)O_F e ⊕ O_F f` has norm in `ℤ₂` and scale `π_F^(−1)O_F`.
- If `F/F₀` is unramified, the hyperbolic plane `πO_F e ⊕ O_F f` with `H(e, f) = 1` is integral and `πO_F`-modular of rank two, and it lies in the unimodular `O_F e ⊕ O_F f`.
- When F is split, in the line `V = F` with `H(x, y) = x̄y` (`V₁ = V₂ = F₀`, `⟨a, b⟩ = ab`), the lattice `(O_{F₀}, πO_{F₀})` has scale `πO_F` and is `πO_F`-modular of rank one; it lies in the unimodular `(O_{F₀}, O_{F₀})`.

### 2.8 Quaternionic hermitian lattices

Construct `QuaternionicIntegralHermitianLattice.ofOrderStableCarrier` (2.8.1): An embedded full central-ring lattice L in a right quaternion module is stable under the chosen star-stable quaternion order O. A nondegenerate pairing h has h(xa,yb)=star(a)h(x,y)b and h(y,x)=star(h(x,y)); integrality means h(L,L)⊂O. The right module is represented by the opposite-ring action and the quaternion algebra and standard involution by an actual algebra-isomorphism model.
Characteristic-zero central fraction field, standard-involution quaternion algebra, order full over the central ring, and a right module whose opposite-ring action is compatible with central scalar multiplication. The pairing is perfect on the generic space; integral regularity is an additional condition.
The basic theory includes the actual O-stable R-lattice and quaternionic pairing; retention of the coefficient order and its involution; localizing order, lattice and pairing simultaneously.
(Source: Emery–Kim 2022, §5.1, printed pp.10–11.)
*Needs:* 2.2 `IntegralQuadraticLattice.ofCarrier`, QuadraticFormInvariants Layer 2.
**Checks.**

- For a star-stable quaternion order O, H(x,y)=star(x)y on O satisfies the integral pairing condition.
- Taking reduced trace of H(1,1)=1 gives 2, so reduced-trace metric normalization is a separate comparison.
- Changing the order changes the integral-isometry problem even when the ambient quaternion algebra is unchanged.
- On the Lipschitz order of Hamilton's rational quaternions with `h(x,y) = x̄y`, `h(i,i) = 1`, and the Hurwitz element `(1+i+j+k)/2` is not in the lattice: the Hurwitz order is a different, larger star-stable order.

2.8.2. Prove that for a quaternion order over the number ring, standard involution preserves the order.
(Source: Emery–Kim 2022, §5.1, printed p.10.)
*Needs:* 2.8.1 `QuaternionicIntegralHermitianLattice.ofOrderStableCarrier`.

2.8.3. Prove that for a right order module L, its dual of right-linear maps to the order becomes a right module by (f·a)(x)=star(a)f(x). The adjoint x↦h(x,−) is right-linear for this action.
(Source: Emery–Kim 2022, §5.1, printed pp.10–11.)
*Needs:* 2.8.1 `QuaternionicIntegralHermitianLattice.ofOrderStableCarrier`, 2.8.2.

2.8.4. Prove that on a free right order module with diagonal hermitian coefficients central units `a_i`, the adjoint is an isomorphism, with inverse on dual basis `e_i*↦e_i a_i^−1`.
(Source: Emery–Kim 2022, Lemma 5.1 and full proof, printed p.11.)
*Needs:* 2.8.3.

2.8.5. Prove that for a PID R with fraction field K, a split order O⊗R≅M2(R) and a regular free rank-r right hermitian module, its unitary stabilizer identifies with `Sp_(2r)(R)` inside the generic unitary group identified with `Sp_(2r)(K)`.
(Source: Emery–Kim 2022, Lemma 5.2 and full proof, printed p.11.)
*Needs:* 2.8.4.

### 2.9 Signed hermitian forms over fields with involution and over local fields

*Standing hypotheses.* Nonarchimedean local fields of odd residue characteristic; commutative trivial or quadratic extension with its specified involution. They do not apply to 2.9.2 for a quadratic extension and ε = 1, nor to 2.9.3a and 2.12.1–2.12.2, which hold over every field with a nontrivial involution (2.12.2 for `F₀` of characteristic different from 2), nor to 2.12.3 and 2.12.4, which hold over every nonarchimedean local field of characteristic zero; each of these states its own hypotheses.

The carrier `SignedHermitianSpace K V ε` and its adjoint apply to any commutative field with involution and finite-dimensional V. They store ε=±1, an ε-symmetric sesquilinear pairing and nondegeneracy; finite dimension makes the induced dual map an isomorphism. Construct `signedHermitianAdjoint`, characterized by h(av,w)=h(v,a*w), with `signedHermitianAdjoint_unique`, `signedHermitianAdjoint_id`, `signedHermitianAdjoint_comp` (composition reversal) and `signedHermitianAdjoint_involutive`. The local-field hypotheses above apply to the classification and transfer-image theorems. (Source: Kurinczuk–Skodlerack–Stevens, §3.3, pp.13–14; the adjoint construction is finite-dimensional linear duality.)
**Checks.**

- The zero-dimensional rational space admits both signs; its empty pairing is perfect.
- On the complex line, h(x,y)=conj(x)y is perfect with sign +1 and h(i,i)=1; x y would give −1 at this pair and is not sesquilinear.
- A one-dimensional rational skew-symmetric space cannot be perfect, because its pairing is zero. This negative control uses characteristic different from two.
- Finite dimension is essential for the adjoint: on the direct sum of countably many rational lines with its dot pairing, `T(e_j)=e_0` is an endomorphism, but its adjoint at `e_0` would have every coordinate one. No finitely supported vector has those coordinates.

2.9.1. Prove that for a quadratic extension F/F0 of nonarchimedean local fields of odd residue characteristic, the norm group `N(F^×)` consists of the elements of `F0^×` of even F0-valuation that are squares in F, together with the elements of `F0^×` of odd F0-valuation that are negatives of squares in F. In the unramified case it is exactly the elements of `F0^×` of even valuation.
(Source: Kurinczuk–Skodlerack–Stevens, Lemma 3.1 and full proof, printed pp.10–11.)
*Needs:* Mathlib `Algebra.norm`.

2.9.2. Prove that the determinant of a nondegenerate ε-hermitian field space is a well-defined class modulo the norm group, changes by `N(det B)` under basis change and is multiplicative on orthogonal sums; for the trivial extension the quotient is by squares. For a hyperbolic plane the class is −ε. For a quadratic extension and ε = 1 the statement is made over every field F with a nontrivial involution `x ↦ x̄`, with fixed field `F₀`, so that `F/F₀` is a separable quadratic extension, and norm `N : F^× → F₀^×`, and not only under the standing hypotheses: the determinant of a Gram matrix `G = (h(e_i, e_j))` lies in `F₀^×`, `det(g^* G g) = N(det g) det G` with `g^*` the conjugate transpose, and the Gram matrix of an orthogonal sum is block diagonal.
(Source: Kurinczuk–Skodlerack–Stevens, §3.2, printed pp.12–13; Kirschmer 2016, Definition 2.1.3 (5), pp. 12–13; Scharlau 1985.)
*Needs:* the carrier `SignedHermitianSpace` of §2.9, 2.1.2, 2.9.1 for the local norm group; Mathlib `Matrix.det_mul`, `Matrix.det_conjTranspose`, `Algebra.norm`.
**Checks.**

- The hyperbolic plane, with Gram matrix `[[0, 1], [1, 0]]`, has determinant −1, and the orthogonal sum of r hyperbolic planes and the line with Gram matrix `(a)` has determinant `(−1)^r a`.
- Over `ℚ(i)/ℚ` the line with Gram matrix `(3)` has nontrivial determinant class: 3 is not a sum of two rational squares.

Construct `signedHermitianTwist` (2.9.3): for perfect ε-hermitian h and invertible endomorphism a with adjoint(a)=ηa, η=±1, put `h_a(v,w)=h(v,aw)`. This is perfect ηε-hermitian and its adjoint is `b↦a^−1 adjoint(b)a`.
The basic theory includes composition of the perfect sesquilinear form in its second variable with the given unit endomorphism; evaluation as h(v,aw); the endomorphism adjoint is conjugated by a, with the displayed order.
(Source: Kurinczuk–Skodlerack–Stevens, §3.3, printed pp.13–14.)
*Needs:* 2.7.1 `IntegralHermitianLattice.ofCarrier`.
**Checks.**

- a=1 leaves h unchanged.
- A scalar of negative involution changes hermitian to skew-hermitian.
- a=0 fails perfectness in positive rank and is excluded.

2.9.3a. Prove Witt's theorems for hermitian spaces. Let `F/F₀` be as in 2.9.2, of any characteristic. A hermitian space is a `SignedHermitianSpace F V 1` and a skew-hermitian space a `SignedHermitianSpace F V (−1)`; `U(V)` is the group of F-linear isometries of V onto itself, a subspace is an F-subspace, and `⟨a₁, …, a_n⟩`, for `a_i ∈ F₀^×`, is `F^n` with `h(x, y) = Σ a_i x̄_i y_i`. Prove:
(a) every hermitian space has an orthogonal basis `x₁, …, x_n` with `h(x_i, x_i) ∈ F₀^×`, and every skew-hermitian space `(W, w)` has an orthogonal basis with `w(x_i, x_i) ∈ δF₀^×` for any `δ ∈ F^×` with `δ̄ = −δ` (the values `w(x, x)` lie in the kernel `δF₀` of the trace);
(b) Witt extension: every isometry between subspaces of a hermitian space V extends to an element of `U(V)`;
(c) Witt cancellation: `U ⊥ V ≅ U ⊥ V′` implies `V ≅ V′`;
and (b), (c) for skew-hermitian spaces as stated.
The proof: (a) if `h(x, x) = 0` for every x, then `Tr(λh(x, y)) = h(λ̄x + y, λ̄x + y) − h(λ̄x, λ̄x) − h(y, y) = 0` for all x, y and `λ ∈ F`, so `h = 0` by the nondegeneracy of the trace form of the separable `F/F₀`; hence a nondegenerate h on a space of positive dimension has some x with `h(x, x) ≠ 0`; split off `Fx` and induct. For a skew-hermitian w, `δ^(−1)w` is hermitian, as `δ̄ = −δ`: it is the twist 2.9.3 of w by the scalar `δ^(−1)`, with the same orthogonal bases, isometries and unitary group; an orthogonal basis for `δ^(−1)w` with values in `F₀^×` has `w(x_i, x_i) ∈ δF₀^×`, and (b), (c) for w are (b), (c) for `δ^(−1)w`. (b), (c): every hermitian form over the separable `F/F₀` is trace-valued (`h(x, x) ∈ F₀ = Tr(F)`), and Witt's theorem for trace-valued ε-hermitian forms holds in every characteristic: induction on the dimension of the subspace, moving one vector at a time by elements of `U(V)` fixing a hyperplane pointwise, namely the unitary reflections `y ↦ y + (λ − 1)h(x, x)^(−1)h(x, y)x` with `N(λ) = 1`, for `h(x, x) ≠ 0`, and the unitary transvections `y ↦ y + μh(u, y)u` with u isotropic and `μ + μ̄ = 0`; (c) follows from (b).
(Source: Scharlau 1985, Chapter 7, after Witt 1937; Knus 1991; Kirschmer 2016, Theorem 2.1.4, for the orthogonal basis.)
*Needs:* the carrier `SignedHermitianSpace` of §2.9, 2.9.3 `signedHermitianTwist`; Mathlib `LinearMap.IsOrthoᵢ`, `Algebra.trace`.
**Checks.**

- Over `𝔽₄/𝔽₂` (characteristic two) the form `h(x, y) = x̄₁y₁ + x̄₂y₂` has the orthogonal basis `e₁, e₂`; the vector `(1, 1)` has `h = 1 + 1 = 0` and lies in no orthogonal basis.
- The nontrivial involution is essential to (a): for the trivial involution the alternating form `x₁y₂ − x₂y₁` is nondegenerate, every vector has value zero, and there is no orthogonal basis.
- Over `ℂ/ℝ` the skew-hermitian line `w(x, y) = i x̄y` has `w(x, x) = i|x|² ∈ iℝ^×` for `x ≠ 0`; with `δ = i` these values lie in `δℝ^×`, and `δ^(−1)w = x̄y`.
- Over `ℚ(i)/ℚ`, `⟨1, 2⟩ ≅ ⟨1, 1⟩` because `2 = N(1 + i)`, and cancellation gives `⟨2⟩ ≅ ⟨1⟩`: `x ↦ (1 + i)^(−1)x` is an isometry from `⟨1⟩` onto `⟨2⟩`.

2.9.4. Prove that the exact-category Witt quotient for finite signed-hermitian vector spaces identifies with the anisotropic-class Witt group. For a quadratic extension it has order four, C2×C2 when −1 is a norm and C4 otherwise. The trivial-extension alternating case is zero; the orthogonal case imports the field Witt theory.
(Source: Kurinczuk–Skodlerack–Stevens, §3.4, Proposition 3.12, printed p.14.)
*Needs:* 2.9.1, QuadraticFormInvariants Layer 4.

2.9.5. Prove that for γ≠0 with involution(γ)=ηγ, scalar twisting induces an additive equivalence Wε(F/F0)→Wηε(F/F0), with inverse twist by `γ^−1`.
(Source: Kurinczuk–Skodlerack–Stevens, §3.4, printed p.14.)
*Needs:* 2.9.3 `signedHermitianTwist`, 2.9.4.

Construct `signedHermitianTransfer` (2.9.6): for finite E/F with extending involutions and a nonzero involution-equivariant F-linear map λ:E→F, restriction of scalars with λ∘h gives a perfect ε-hermitian form. It sends a hyperbolic E-plane to [E:F] hyperbolic F-planes and induces a Witt homomorphism.
The basic theory includes transfer of an actual sesquilinear field form using a nonzero equivariant functional; evaluation as λ(h(v,w)); a hyperbolic plane transfers to [E:F] hyperbolic planes; the induced additive map on the exact Witt quotients.
(Source: Kurinczuk–Skodlerack–Stevens, §3.5, printed p.15.)
*Needs:* 2.9.4, QuadraticFormInvariants Layer 9.
**Checks.**

- E=F and λ=id give the identity.
- A hyperbolic plane transfers to degree-many hyperbolic planes.
- The zero linear functional on a positive-rank space is degenerate and is excluded.
- The scalar-tower law is required: the F-action on the underlying module must be the restriction of the E-action. Two unrelated module structures do not make λ∘h sesquilinear over F.
- Over 𝔽₂ the diagonal bilinear plane with matrix diag(1,1) has the isotropic line (1,1), but is nonalternating since B((1,0),(1,0))=1. Thus a Lagrangian alone cannot define a hyperbolic bilinear form in characteristic two.

2.9.7. Prove that for a self-dual extension E=F[β] with involution β↦−β, the image of the signed Witt transfer does not depend on the nonzero equivariant functional λ.
(Source: Kurinczuk–Skodlerack–Stevens, Proposition 3.13(i) and proof, printed p.15.)
*Needs:* 2.9.6 `signedHermitianTransfer`, 2.9.5.

2.9.8. Prove that for the self-dual extension, transfer sends the unique maximal anisotropic Witt class to the target maximal class.
(Source: Kurinczuk–Skodlerack–Stevens, Proposition 3.13(ii) and printed proof, printed p.15; Skodlerack–Stevens, *Intertwining semisimple characters for p-adic classical groups*, Theorem 4.4, Proposition 4.6 and Lemma 4.7 with proofs, printed pp.13–14, supply the cited transfer argument.)
*Needs:* 2.9.7.

2.9.9. Prove that outside the alternating trivial-extension case, for a self-dual E=F[β] extension, signed transfer is injective separately on the even and the odd anisotropic-dimension classes. It need not be globally injective.
(Source: Kurinczuk–Skodlerack–Stevens, Proposition 3.14 and full proof, printed p.15.)
*Needs:* 2.9.8, 2.9.4.

### 2.10 Integral spinor norms over a local ring

2.10.1. Let `A` be a local domain whose fraction field `K` has characteristic different from 2, for instance `A = ℤ₂` with `K = ℚ₂`, and let `q` be a quadratic form on `Aⁿ`, `n ≥ 1`, with polar form `b_q(x,y) = q(x+y) − q(x) − q(y)`, nondegenerate as a quadratic module in the sense of the conventions for ReductiveGroups §§9B.5–9B.8: for `n` even the Gram determinant of `b_q` is a unit of `A`, and for `n` odd its half-discriminant is a unit. For `q(x) = xᵀcx` with `c ∈ M_n(ℤ₂)` this says that `det(c + cᵀ)` lies in `ℤ₂^×` for `n` even and in `2ℤ₂^×` for `n` odd. Let `SO(q)(A)` be the group of `g ∈ GL_n(A)` with `q ∘ g = q` and `det g = 1`. Prove that for every `g ∈ SO(q)(A)` the spinor norm `θ(g) ∈ K^×/K^{×2}` of `g`, read in `SO(q)(K)`, lies in the image of `A^×`. The spinor norm is the one of 2.4.2–2.4.5: `θ(τ_(v_1) ⋯ τ_(v_k)) = q(v_1) ⋯ q(v_k)` for the reflections `τ_v(x) = x − (b_q(v,x)/q(v))·v` with `q(v) ≠ 0`; on `SO(q)` the number `k` is even, so normalising the reflections by `b_q(v,v) = 2q(v)` instead gives the same class. At `A = ℤ₂` this is the dyadic counterpart of the nondyadic statement 2.4.2, with no hypothesis beyond the nondegeneracy of `q` as a quadratic module.
Route: ReductiveGroups §9B.6 identifies `SO(q)(A)` with the `A`-points of its group scheme `SO(q)`: for `n` odd by definition, and for `n` even because `det = (−1)^(D_q)`, the Dickson invariant `D_q` is constant on the connected `Spec A`, and `−1 ≠ 1` in `A`. By ReductiveGroups §9B.7 the sequence `1 → 𝔾_m → GSpin(q) → SO(q) → 1` is exact as fppf sheaves over `A`, and `H¹_fppf(Spec A, 𝔾_m) = Pic(A) = 0` because `A` is local (SchemeAndStackFoundations §2.11), so `g` lifts to some `h ∈ GSpin(q)(A)`. The Clifford norm `ν(h)` lies in `𝔾_m(A) = A^×`, and by the field-points clause of ReductiveGroups §9B.7 its class in `K^×/K^{×2}` is the spinor norm of `g`: for `h = v_1 ⋯ v_k` a product of an even number of anisotropic vectors of `Kⁿ`, `ν(h) = q(v_1) ⋯ q(v_k)` and `h` acts on `Kⁿ` as `τ_(v_1) ⋯ τ_(v_k)`.
(Source: deduction from the exact sequence of ReductiveGroups §9B.7 and Hilbert 90 over the local ring `A`.)
*Needs:* 2.4.2–2.4.5; ReductiveGroups §9B.6 and §9B.7; SchemeAndStackFoundations §2.11; Tau Ceti `CliffordAlgebra.spinorNorm`.
**Checks.**

- Over `ℤ₂` with `q = xy`, the Gram determinant of `b_q` is `−1`, and for a unit `u` the element `diag(u, u⁻¹) = τ_(1,1) τ_(1,u)` of `SO(q)(ℤ₂)` has spinor norm `q(1,1)·q(1,u) = u`; with `u = 3` the image contains a nonsquare unit class, so the conclusion is membership in the unit classes, not triviality. The element `diag(2, 1/2)` of the Checks of 2.4.5 has spinor norm `[2]` and is not integral.
- Over `ℤ₂` the form `q = x² + y²` is not nondegenerate: the Gram matrix of `b_q` is `diag(2,2)`, of determinant `4`. The integral rotation `(a,b) ↦ (−b,a)` is `τ_(1,1) τ_(1,0)` and has spinor norm `q(1,1)·q(1,0) = 2`, which is not the class of a unit, so the nondegeneracy hypothesis cannot be dropped.
- For `n = 1`, `q = u x²` with `u ∈ A^×` has half-discriminant `u`, and `SO(q)(A)` is trivial.

### 2.11 Short independent vectors of hermitian lattices over CM orders

2.11.1. Fix integers `n, r ≥ 1`. Prove that there are constants `C_(n,r) > 0` and `a_(n,r) > 0`, depending only on `n` and `r`, with the following property. Let `E` be a CM field of degree `2n` with complex conjugation `x ↦ x̄`, `R ⊆ E` an order stable under conjugation, `L ⊂ E^r` a full `ℤ`-lattice with `R·L ⊆ L`, and `h` a hermitian form on `E^r`, conjugate-linear in its first argument as in 2.7.1 and positive definite at every archimedean place: `σ(h(x,x)) > 0` for every embedding `σ : E → ℂ` and every `x ≠ 0`. Let `N ≥ 1` be an integer such that the symmetric `ℚ`-bilinear form `q(x,y) = N·Tr_(E/ℚ) h(x,y)` takes integer values on `L × L`, and put `D = max(2, |disc R|, N, det Gram_L(q))`, the Gram determinant being taken in any `ℤ`-basis of `L`. Then there are `v_1, …, v_r ∈ L`, linearly independent over `E`, such that `|σ(h(v_i,v_j))| ≤ C_(n,r)·D^(a_(n,r))` for all `i, j` and every embedding `σ`, and such that the sublattice `R v_1 + ⋯ + R v_r`, a direct sum of `ℤ`-rank `2nr`, has index at most `C_(n,r)·D^(a_(n,r))` in `L`.
Route: write `m = 2nr`. The form `q` is positive definite, since `Tr_(E/ℚ) h(x,x)` is the sum of the positive numbers `σ(h(x,x))`, and integral on `L`, so `(L, q)` is a positive definite integral lattice of rank `m` whose squared minima `λ_i^sq(L)` (1.2.13a) are all at least `1`. By 1.2.14, Tau Ceti's upper half of Minkowski's second theorem, `ZLattice.covolume_sq_eq_det_gram` and the ball-volume bound 1.1.5, `∏_i λ_i^sq(L) ≤ m^m·det Gram_L(q)`, so every `λ_i^sq(L)` is at most `m^m·D`. A family attaining the squared minima is linearly independent over `ℚ` and spans `E^r` over `ℚ`, so it contains `r` vectors `v_1, …, v_r` linearly independent over `E`, each with `q(v_i,v_i) ≤ m^m·D`. For every `σ`, `σ(h(v,v)) ≤ Tr_(E/ℚ) h(v,v) ≤ q(v,v)`, and the Cauchy–Schwarz inequality for the positive definite hermitian form `σ ∘ h` gives `|σ(h(v_i,v_j))| ≤ m^m·D`. For the index, apply the same argument to `R` with the positive definite integral form `Tr_(E/ℚ)(x̄y)`, whose Gram determinant is `|disc R|` and whose value at `ω` is `∑_σ |σ(ω)|²`: there are `ω_1, …, ω_(2n) ∈ R`, linearly independent over `ℚ`, with `|σ(ω_k)|² ≤ (2n)^(2n)·|disc R|` for every `σ`. Then `q(ω_k v_i, ω_k v_i) = N·∑_σ |σ(ω_k)|²·σ(h(v_i,v_i)) ≤ (2n)^(2n)·m^m·D²`; the `m` vectors `ω_k v_i` are a `ℤ`-basis of a sublattice `M′` of `R v_1 ⊕ ⋯ ⊕ R v_r`, and by Hadamard's inequality (SuccessiveMinima 0.1) the covolume of `M′` is at most `((2n)^(2n)·m^m·D²)^(nr)`. Since the covolume of `L` is `det Gram_L(q)^(1/2) ≥ 1`, this bounds `[L : M′]`, hence `[L : R v_1 ⊕ ⋯ ⊕ R v_r]`. So `a_(n,r) = 2nr` and `C_(n,r) = ((2n)^(2n)·m^m)^(nr)` are admissible.
(Source: Pila–Tsimerman [PT], Lemma 3.7 and its proof, preprint p. 9, for the independent vectors; the index bound comes from the same minima.)
*Needs:* 1.1 `intrinsic_ball_lower_bound`, 1.2.13a, 1.2.14; 2.7.1 (the sesquilinear convention); SuccessiveMinima 0.1; Tau Ceti `ZLattice.prod_successiveMin_mul_measure_le_two_pow_mul_covolume` and `ZLattice.covolume_sq_eq_det_gram`; Mathlib `ZLattice.covolume_div_covolume_eq_relIndex'`.
**Checks.**

- `E = ℚ(i)`, `n = r = 1`, `R = L = ℤ[i]`, `h(x,y) = k·x̄y` for an integer `k ≥ 1`, `N = 1`: `Gram_L(q) = diag(2k, 2k)`, so `D = 4k²`. Every nonzero `v ∈ L` has `h(v,v) = k|v|² ≥ k`, so no bound independent of `D` exists, while `v_1 = 1` has `h(1,1) = k` and index `1`.
- `R = ℤ[2i]`, of discriminant `−16`, acting on `L = ℤ[i]` with `h(x,y) = x̄y` and `N = 1`: here `D = 16`, and every nonzero `v ∈ L` has `[L : Rv] = 2|v|² ≥ 2`, so the index bound must involve the order and not only `L`; `v_1 = 1` has index `2`.
- In `L = R = ℤ[i]` the vector `2` is linearly independent over `E` but `[L : R·2] = 4`: the index bound is a property of the chosen vectors, not of every independent family.

### 2.12 Witt decomposition and local classification of hermitian spaces

2.12.1. Prove the Witt decomposition of a hermitian space. With `F/F₀` as in 2.9.2, a vector x of a hermitian space V is isotropic if `x ≠ 0` and `h(x, x) = 0`, and V is anisotropic if it has no isotropic vector; the hyperbolic plane `ℍ` is `F²` with Gram matrix `[[0, 1], [1, 0]]`. Prove that every isotropic vector lies in a subspace isometric to `ℍ`, which is an orthogonal summand; that every hermitian space decomposes as `ℍ^r ⊥ V_an` with `V_an` anisotropic; and that r, the Witt index of V, and the isometry class of `V_an`, its anisotropic kernel, are unique. The proof: for x isotropic, nondegeneracy gives y with `h(x, y) = 1`; choose `μ ∈ F` with `μ + μ̄ = −h(y, y)`, possible because the trace is onto `F₀`; then `h(y + μx, y + μx) = h(y, y) + μ + μ̄ = 0`, and `x, y + μx` is a hyperbolic basis of a nondegenerate plane, which splits off. Uniqueness of r and `V_an` by 2.9.3a(c).
(Source: Scharlau 1985, Chapter 7; Knus 1991.)
*Needs:* 2.9.3a.
**Checks.**

- `⟨1, −1⟩` has the isotropic vector `(1, 1)` and is isometric to `ℍ` over every `F/F₀`; `det ℍ = −1`.
- Over `ℚ(i)/ℚ`, `⟨1, 1⟩` is anisotropic, since `N(x) + N(y) = 0` forces `x = y = 0`, while `⟨1, −1⟩ ≅ ℍ`.

2.12.2. Prove Jacobson's theorem. Let `F/F₀` be as in 2.9.2 with `F₀` of characteristic different from 2, and write `F = F₀(√d)`. To a hermitian space `(V, h)` of dimension n attach the quadratic form `q_h(x) = h(x, x)` on the 2n-dimensional `F₀`-space V; its polar pairing is `Tr h(x, y)`. Prove that `h ≅ h′` if and only if `q_h ≅ q_{h′}`; that `q_h ≅ ⟨1, −d⟩ ⊗ ⟨a₁, …, a_n⟩`, a tensor product of diagonal quadratic forms over `F₀`, for an orthogonal basis with `h(x_i, x_i) = a_i`; and in particular that h is isotropic if and only if `q_h` is. The proof: `q_h` on `Fx_i` is `a_i N(z) = a_i(z₁² − dz₂²)`, the diagonal quadratic form `⟨a_i, −da_i⟩` (QuadraticFormInvariants Layer 0). For the converse, induction on n: if `q_h ≅ q_{h′}`, the value `a₁` is represented by `q_{h′}`, hence by `h′`; a vector y with `h′(y, y) = a₁` splits the line `⟨a₁⟩` off `h′`, and Witt cancellation for quadratic forms (QuadraticFormInvariants Layer 1) cancels `⟨a₁, −da₁⟩`. Isotropy: `q_h(x) = h(x, x)`.
(Source: Jacobson 1940, §2, the Theorem and formula (7), p. 267; Scharlau 1985, Chapter 10.)
*Needs:* 2.9.3a; QuadraticFormInvariants Layers 0 and 1.
**Checks.**

- For `F = ℂ` and `F₀ = ℝ`, the hermitian space `⟨1, −1⟩` has `q_h = ⟨1, 1, −1, −1⟩`.
- Over `ℚ(i)/ℚ` (`d = −1`), the hermitian lines `⟨1⟩` and `⟨2⟩` are isometric (`2 = N(1 + i)`), and so are their quadratic forms `x² + y²` and `2x² + 2y²`; `⟨1⟩` and `⟨3⟩` are not, and neither are `x² + y²` and `3x² + 3y²`, the first not representing 3 over ℚ.

2.12.3. Prove the classification of hermitian spaces over a nonarchimedean local field of characteristic zero, in every residue characteristic. Let `F₀` be a nonarchimedean local field of characteristic zero and `F/F₀` a quadratic field extension with its nontrivial automorphism; no hypothesis is made on the residue characteristic. Prove: (a) two hermitian spaces are isometric if and only if they have the same dimension and the same determinant class (2.9.2); (b) `F₀^×/N(F^×)` has order two, and for every `n ≥ 1` both of its classes are determinants of n-dimensional hermitian spaces; (c) every hermitian space of dimension at least 3 is isotropic, and one of dimension 2 is isotropic if and only if `−det V ∈ N(F^×)`.
The proof: `[F₀^× : N(F^×)] = 2` by local reciprocity (ClassFieldTheory §6.1, `localArtinEquiv`). The set `N(F^×) ∪ {0}` is not closed under addition: otherwise, being closed in `F₀`, stable under multiplication and containing 1, it would contain every `m·1` with `m ∈ ℕ` and hence, being closed, `−1 = lim_k (p^k − 1)·1` (p the residue characteristic); it would then be a subfield, open because `N(F^×)` is open, hence equal to `F₀`, contradicting the index two. So there are norms a, b with `a + b ∉ N(F^×) ∪ {0}`, and `⟨1, 1⟩` represents both classes; every binary `⟨a, b⟩` does (directly if `a/b ∉ N(F^×)`, and as `a⟨1, 1⟩` otherwise), hence represents every `c ∈ F₀^×`. (c): `⟨a, b, c, …⟩` is isotropic because `⟨a, b⟩` represents `−c`, and `⟨a, b⟩` is isotropic if and only if `−b/a ∈ N(F^×)`. (a): split off hyperbolic planes (2.12.1) until the dimension is at most two; a binary space represents 1 and is therefore `⟨1, det⟩`, and a line is `⟨det⟩`; so `V ≅ ℍ^r ⊥ ⟨(−1)^r det V⟩` for `n = 2r + 1`, and for `n = 2r` either `V ≅ ℍ^r` or `V ≅ ℍ^(r−1) ⊥ ⟨1, (−1)^(r−1) det V⟩`, according as `(−1)^r det V` is a norm or not. (b): `⟨1, …, 1, a⟩` with a in either class.
(Source: Kirschmer 2016, Theorem 3.2.3 and Corollary 3.2.4, pp. 29–30; Jacobowitz 1962; Jacobson 1940, §3, case (1), p. 267; Scharlau 1985, Chapter 10.)
*Needs:* 2.9.2, 2.9.3a, 2.12.1; ClassFieldTheory §6.1 (`localArtinEquiv`).
**Checks.**

- For the inert `ℚ₃(i)/ℚ₃`, −1 is a norm and 3 is not; `⟨1, 1⟩` is hyperbolic and `⟨1, 3⟩` is anisotropic.
- Over the dyadic `ℚ₂(i)/ℚ₂`, 3 is not a norm (`x² + y² = 3` has no solution in `ℚ₂`), and `⟨1⟩`, `⟨3⟩` are the two classes in dimension one; unlike 2.9.1, no odd residue characteristic is assumed.

2.12.4. Prove the Witt index formula over a nonarchimedean local field. In the setting of 2.12.3, let `χ_{F/F₀} : F₀^× → {±1}` be the character with kernel `N(F^×)`, and for a hermitian space V of dimension n put `sgn(V) = χ_{F/F₀}((−1)^(n(n−1)/2) det V)`, the normalized sign of V. Prove that the anisotropic kernel of V has dimension 0, 1 or 2; that the Witt index of V is `⌊n/2⌋` unless n is even and `sgn(V) = −1`, in which case it is `n/2 − 1`; and that for odd n the two isometry classes of dimension n both have Witt index `(n − 1)/2` and are distinguished by `sgn(V)`. The proof: the normal forms in the proof of 2.12.3, with `det ℍ^r = (−1)^r` and `(−1)^(n(n−1)/2) = (−1)^r` for `n = 2r`.
(Source: Kirschmer 2016, Theorem 3.2.3 and Corollary 3.2.4, pp. 29–30; Jacobowitz 1962; Harris–Kudla–Sweet 1996, for the sign; Scharlau 1985, Chapter 10.)
*Needs:* 2.12.1, 2.12.3.
**Checks.**

- For `n = 2`, `sgn(V) = χ_{F/F₀}(−det V)`, which is 1 exactly for the hyperbolic plane (2.12.3(c)).
- `sgn(ℍ^r) = 1` for every r: `(−1)^(r(2r−1))·(−1)^r = 1`.

### Examples

`ℤ ⊂ ℚ` with `q(x) = x²` is an integral quadratic lattice whose polar pairing `2xy` is not unimodular. `ℤ` and `2ℤ` in `(ℚ, x²)` are not in one genus. Over `ℤ₂` the form `[1,1,1]` (that is `x² + xy + y²`) is atomic and binary; the substitution `(x,y) ↦ (x + y/3, y/3)` shows that the coefficient triple of an atomic presentation is not an isometry invariant. For `q = xy` the product of the reflections in `(1,1)` and `(1,2)` is `diag(2, 1/2)`, with spinor norm `[2]`, a nonsquare unit at `3` and outside the spin image at `2`. The Lipschitz order in Hamilton’s quaternions with `h(x,y) = x̄y` is a quaternionic integral hermitian lattice.

### Dependencies

QuadraticFormInvariants Layers 0, 1, 2, 3, 4, 5, 6 and 9; GlobalQuadraticForms Layers 5 and 6; ClassFieldTheory Layer 6 (finite local reciprocity, for 2.7.6 and 2.12.3); Completed IntegralLattices Layers 1, 2 and 4; Tau Ceti's spinor norm with its local, real, integral and adelic images (the declarations under *From Tau Ceti*) and RepresentationTheory/SpinRepresentations Layer 2 for the spin cover; AdelicAlgebraicGroups AA.1 for finite adelic points, with AA.3.4 (*class-number-finite*) and AA.4.2 (*strong-approximation-sufficiency*) for 2.4.7 and 2.4.8; ReductiveGroups 9D.1 for the unitary groups of 2.4.7 and 2.4.8; ReductiveGroups §§9B.6–9B.7, with the conventions for §§9B.5–9B.8, and SchemeAndStackFoundations §2.11 for the integral spinor norms of 2.10; Layer 1, SuccessiveMinima 0.1 and the `ZLattice` covolume and minima declarations named in 2.11 for its short vectors; Mathlib `Submodule.IsFullLattice`, `QuadraticMap`, `LinearMap.BilinForm.dualSubmodule`, `Quaternion`, the DVR and PID module theory with `Module.length` and the Smith normal form, `Algebra.trace` and `Algebra.norm`.

## Layer 2a: Hermitian forms over a quadratic extension of number fields

This layer carries the isometry theorem of GlobalQuadraticForms (its 6.3) to hermitian forms, through the quadratic form `x ↦ h(x, x)`. Its conventions are these. `E/K` is a quadratic extension of number fields, `x ↦ x̄` its nontrivial `K`-automorphism, `N = N_{E/K}`, and `E = K(√d)` with `d ∈ Kˣ` not a square. A hermitian space is a finite-dimensional `E`-vector space `V` with a nondegenerate form `h`, conjugate-linear in the first variable and linear in the second, with `h(y, x) = h(x, y)‾`: a `SignedHermitianSpace E V 1` of §2.9, with `E/K` in the place of `F/F₀`. In a basis, `V = Eⁿ` and `h(x, y) = x̄ᵀ M y` with `M ∈ GL_n(E)` and `M̄ᵀ = M`; two such spaces are isometric exactly when `M′ = B̄ᵀ M B` for some `B ∈ GL_n(E)`. For `a₁, …, aₙ ∈ Kˣ`, `⟨a₁, …, aₙ⟩_E` is the diagonal hermitian form `Σ aᵢ x̄ᵢ yᵢ` on `Eⁿ`, the space `⟨a₁, …, aₙ⟩` of 2.9.3a; the subscript distinguishes it from the quadratic form `⟨a₁, …, aₙ⟩`. The hyperbolic plane `ℍ` is `E²` with Gram matrix `[[0, 1], [1, 0]]`, as in 2.12.1.

At a place `v` of `K`, finite, real or complex, `E_v = E ⊗_K K_v` carries the involution extended from `E`; it is a field, or `K_v × K_v` with the exchange of the factors, in which case `v` splits in `E` (every complex place splits). `V_v = V ⊗_K K_v` carries the extended form, and in a basis of `V` it has the same Gram matrix `M`, read over `E_v`. In this layer "at every place" includes the complex places. `K_v` is `v.adicCompletion K` at a finite place and the completion at an infinite place, read in `ℝ` at a real place. A real place `w` is inert in `E` when `E_w ≅ ℂ`. The determinant class `det V ∈ Kˣ/N(Eˣ)` is the class of `det M`, which lies in `K` and changes by `N(det B)` under a change of basis (2.9.2); locally `det V_v ∈ K_vˣ/N(E_vˣ)`. `η_v : K_vˣ → {±1}` is the character with kernel `N(E_vˣ)`: it is trivial where `v` splits, it is the sign at a real place inert in `E`, it is the character `χ_{E_v/K_v}` of 2.12.4 at a finite place nonsplit in `E`, and `η_v(a) = (a, d)_v` at the finite and the real places. At a real place `w` inert in `E`, `V_w` has a signature `(r_w, s_w)`, `r_w + s_w = dim V` (Sylvester's law of inertia; Kirschmer 2016, Proposition 2.1.5 (1), p. 13), and `η_w(det V_w) = (−1)^{s_w}`. For a local space `V_v` of dimension `n`, the normalized sign is `sgn(V_v) = η_v((−1)^{n(n−1)/2} det V_v)`, that of 2.12.4 at a finite place nonsplit in `E`. A vector `x` of a hermitian space over `E_v` is isotropic if `h(x, x) = 0` and `E_v x` is free of rank one (over a field, `x ≠ 0`; at a split place, both components of `x` are nonzero); a space is isotropic if it has an isotropic vector. The trace form of `(V, h)` is the quadratic form `q_h(x) = h(x, x)` on `V` regarded as a `K`-space of dimension `2 dim V`, as in 2.12.2. `U(V)(K)` is the group of `E`-linear isometries of `V` onto itself. The Lean statements of 2a.1 and 2a.2 are in Gram matrices over `E ⊗[K] K_v`, with the involution an explicit `K`-algebra automorphism of `E` different from the identity.

At a split place, finite or infinite, `V_v = V₁ × V₂` along the two idempotents of `E_v`, `h` pairs `V₁` with `V₂` perfectly, and dual bases `u_i`, `u_i^*` give the orthogonal basis `x_i = (u_i, u_i^*)` with `h(x_i, x_i) = 1`: every hermitian space of rank `n` over `E_v` is isometric to `⟨1, …, 1⟩_E` read over `E_v`. So it is determined by its rank, the orthogonal complement of a nondegenerate subspace is determined by its rank, a space of rank at most one is anisotropic, and a space of rank at least two contains the plane spanned by `x₁`, `x₂`, which is `ℍ` because `−1 = N((1, −1))` (Kirschmer 2016, Theorem 2.1.4 and Proposition 2.1.5 (2), p. 13).

### 2a.1 Landherr's theorem: the Hasse principle

Prove that two hermitian spaces `V, V′` over `E` are isometric exactly when `V_v ≅ V′_v` at every place `v` of `K`. Equivalently, `V` and `V′` have the same dimension and the same determinant class, and the same signature at every real place inert in `E`. In Gram matrices (`hermitian_congr_iff_forall_place`): for `M, M′ ∈ GL_n(E)` with `M̄ᵀ = M` and `M̄′ᵀ = M′`, there is `B ∈ GL_n(E)` with `B̄ᵀ M B = M′` if and only if, at every finite and every infinite place `v` of `K`, there is such a `B` in `GL_n(E_v)`.
The proof: the forward direction extends an isometry to the completions. For the reverse, an isometry `V_v ≅ V′_v` over `E_v` is in particular a `K_v`-linear isometry of the quadratic forms `q_{h,v}` and `q_{h′,v}`, at every finite and every real place, split places included, and `q_{h,v}` is the localization of `q_h` (`QuadraticForm.atFinitePlace`, `QuadraticForm.atRealPlace`), since `V_v = V ⊗_K K_v` carries the extended form. The trace forms are regular: for an orthogonal basis with `h(xᵢ, xᵢ) = aᵢ`, the trace form on `E xᵢ` is `aᵢ N(z)`, so `q_h ≅ ⟨a₁, −d a₁, …, aₙ, −d aₙ⟩` (Jacobson's theorem, 2.12.2). So GlobalQuadraticForms 6.3 gives `q_h ≅ q_{h′}` over `K`, and Jacobson's theorem over `K` (of characteristic zero) gives `h ≅ h′`.
The equivalent form: the local classes are determined by these invariants. At a finite place nonsplit in `E` a hermitian space is determined by its dimension and determinant class (the classification over a nonarchimedean local field, 2.12.3); at a split place, finite or infinite, by its dimension alone (every hermitian space over `K_v × K_v` is the standard one, by the head of this layer); at a real place inert in `E` by its signature (Sylvester's law of inertia for hermitian matrices: an orthogonal basis rescaled by `|z|²` gives `⟨1, …, 1, −1, …, −1⟩_E` with `r` entries `1` and `s` entries `−1`, and `r` is the largest dimension of a positive definite subspace). A class of `Kˣ/N(Eˣ)` that is trivial at every place is trivial, by GlobalQuadraticForms 4.3: `N(E_vˣ)` is the set of nonzero values of `x² − d y²` over `K_v`, so an element of `Kˣ` that is a norm from every `E_v` is represented by `⟨1, −d⟩` at every finite and every real place, hence over `K`, and is a norm from `E`. So local isometry at every place gives equal global determinant classes, and conversely equal invariants give local isometry at every place.
(Source: Landherr 1936; Kirschmer 2016, Theorem 2.4.1, p. 20, which refers to Scharlau 1985, Chapter 10, for a proof.)
*Needs:* GlobalQuadraticForms 4.3, 6.3; 2.12.2 (Jacobson's theorem), 2.9.2 (the determinant class), the standard form over the split algebra (head of this layer), 2.12.3 (the classification of hermitian spaces over a nonarchimedean local field by dimension and determinant class); Tau Ceti `QuadraticForm.atFinitePlace`, `QuadraticForm.atRealPlace`; Mathlib `Algebra.IsQuadraticExtension`, `Algebra.TensorProduct`, `Matrix.IsHermitian`, `Matrix.PosDef`.
**Checks.**

- Over `ℚ(i)/ℚ`, `⟨1, 1⟩_E ≅ ⟨1, 2⟩_E`: the determinant classes agree since `2 = N(1 + i)`, and both have signature `(2, 0)`. `⟨1, 1⟩_E` and `⟨1, 3⟩_E` differ at `3`, where `3` is not a norm from `ℚ_3(i)` (inert, odd valuation).
- Over `ℚ(√−3)/ℚ`, `⟨1, 1⟩_E` and `⟨1, 2⟩_E` are both positive definite and not isometric: `2` is not a norm from `ℚ_2(√−3)` (inert, odd valuation) nor from `ℚ_3(√−3)` (`(2, −3)_3 = −1`).
- Over `ℚ(i)/ℚ` (`d = −1`) the trace forms of `⟨1⟩_E`, `⟨2⟩_E` and `⟨3⟩_E` are `⟨1, 1⟩`, `⟨2, 2⟩` and `⟨3, 3⟩`. The first two are isometric over `ℚ` (through `(x, y) ↦ (x + y, x − y)`), as are `⟨1⟩_E` and `⟨2⟩_E`; `⟨1, 1⟩` and `⟨3, 3⟩` are not, since `⟨1, 1⟩` does not represent `3` (GlobalQuadraticForms 6.1), and neither are `⟨1⟩_E` and `⟨3⟩_E`.

### 2a.2 Landherr's theorem: existence with prescribed local invariants

Let `n ≥ 1`. Suppose given, at every finite place `v` of `K` nonsplit in `E`, a class `δ_v ∈ K_vˣ/N(E_vˣ)`, trivial for almost all `v`, and at every real place `w` inert in `E` a signature `(r_w, s_w)` with `r_w + s_w = n`; put `η_w(δ_w) = (−1)^{s_w}`. Prove that there is a hermitian space `V` of dimension `n` over `E` with `det V_v = δ_v` at these finite places and signature `(r_w, s_w)` at these real places if and only if `∏ η_v(δ_v) = 1`, the product over these finite and real places; `V` is then unique up to isometry, by 2a.1. In particular every hermitian space `V` over `E` satisfies the product formula `∏_v η_v(det V_v) = 1`, the product over all places of `K`.
Equivalently, a family of local hermitian spaces of dimension `n`, one at every place of `K`, almost all of trivial determinant class, is the family of localizations of a hermitian space over `E` exactly when `∏_v η_v(det V_v) = 1`. With 2a.1: the map from isometry classes of hermitian spaces of dimension `n` over `E` to such families of local isometry classes is injective, and its image is the set of families with `∏_v η_v(det V_v) = 1`. In Gram matrices (`exists_hermitian_localizations_iff`): matrices `M_v ∈ GL_n(E_v)` with `M̄_vᵀ = M_v`, one at every finite and every infinite place `v` of `K`, with `det M_v ∈ N(E_vˣ)` for almost all finite `v`, are, up to `M_v ↦ B̄ᵀ M_v B`, the localizations of some `M ∈ GL_n(E)` with `M̄ᵀ = M` if and only if the number of places `v` with `det M_v ∉ N(E_vˣ)` is even.
The proof: necessity: `det V_v` is the image of `det V ∈ Kˣ`, and for `a ∈ Kˣ` the product of the `η_v(a) = (a, d)_v` over the finite and the real places is `1` by the localized product formula (GlobalQuadraticForms 4.1, item 3); at the complex and the split places `η_v = 1`. Sufficiency: the sign prescription with a prescribed second argument (GlobalQuadraticForms 4.1, item 3; O'Meara 1963, 71:19a), with `b = d`, `S` the finite places with `η_v(δ_v) = −1` and `T` the real places inert in `E` with `s_w` odd, gives `a ∈ Kˣ` with `(a, d)_v = η_v(δ_v)` at every finite and every real place; its hypotheses (`d` is not a square at the places of `S`, being nonsplit there, and negative at those of `T`, being inert there, and `#S + #T` is even) are the product formula. Choose `a₁, …, a_{n−1} ∈ Kˣ` by weak approximation with `s_w − 1` negative entries at each real place `w` inert in `E` with `s_w ≥ 1` and none where `s_w = 0`, and put `aₙ = a(a₁ ⋯ a_{n−1})⁻¹`. Then `V = ⟨a₁, …, aₙ⟩_E` has `det V = a`, so `det V_v = δ_v` at every finite place nonsplit in `E`, and it has the prescribed signatures, since `a` has the sign `(−1)^{s_w}` at `w`. The equivalent form follows from the local classification in the proof of 2a.1, and in Gram matrices `det M_v ∉ N(E_vˣ)` exactly when `η_v(det M_v) = −1`.
(Source: Scharlau 1985, Chapter 10, for the classification by local and global invariants; Kirschmer 2016, Remark 3.4.2 (3), p. 40, which describes the determinant class by the even set of nonsplit places at which it is not a local norm and constructs the space from that set and the signatures.)
*Needs:* 2a.1; GlobalQuadraticForms 4.1 (item 3: the localized product formula and the sign prescription with a prescribed second argument); 2.12.3 (the classification of hermitian spaces over a nonarchimedean local field); the standard form over the split algebra (head of this layer); Tau Ceti `TauCeti.hilbertSymbol_productFormula`, `TauCeti.NumberField.QuadraticForm.exists_hilbertSymbol_eq_ite`, `TauCeti.GlobalNumberFields.weakApproximation_denseRange`.
**Checks.**

- `K = ℚ`, `E = ℚ(√−3)`, `n = 2`: prescribing `δ_2` nontrivial (`2` is inert and not a norm) and every other class trivial, with signature `(2, 0)`, violates the product formula. `⟨1, 2⟩_E` realizes `δ_2` nontrivial together with `δ_3 = 2`, nontrivial as well (`(2, −3)_3 = −1`), and the product is `1`.

### 2a.3 Coherent and incoherent collections

A collection `𝒞 = (V_v)_v` of local hermitian spaces of dimension `n ≥ 1`, one at every place `v` of `K`, almost all with trivial determinant class, is *coherent* if it is the family of localizations of a hermitian space over `E`, and *incoherent* otherwise (the terms are Kudla's, for quadratic spaces). Prove that `𝒞` is coherent if and only if `∏_v sgn(V_v) = 1`; that for an incoherent `𝒞` and every place `w` nonsplit in `E`, replacing `V_w` by a local space of dimension `n` with `η_w(det)` changed (at a finite `w` the other determinant class; at a real `w` a signature with `s_w` changed by one) gives a coherent collection; and that changing an incoherent collection in this way at two places keeps it incoherent.
The proof: `∏_v sgn(V_v) = ∏_v η_v((−1)^{n(n−1)/2}) · ∏_v η_v(det V_v)`, and the first product is `1` by the product formula for the element `(−1)^{n(n−1)/2}` of `Kˣ` (proof of 2a.2), so the criterion is 2a.2. A change of `η_w(det)` at one place multiplies `∏_v sgn(V_v)` by `−1`, and changes at two places leave it unchanged.
(Source: Landherr 1936, through 2a.2; Kudla 1997, for the terms coherent and incoherent.)
*Needs:* 2a.2; GlobalQuadraticForms 4.1 (item 3: the localized product formula).
**Checks.**

- Over `ℚ(i)/ℚ`, the localizations of `⟨1, 1⟩_E` are positive definite at `∞`, anisotropic at `2` (`−1` is not a norm from `ℚ_2(i)`) and hyperbolic at every odd `p`. Changing only `V_∞` to signature `(1, 1)` gives an incoherent collection; changing also `V_2` to the hyperbolic plane gives the coherent collection of `ℍ`.

### 2a.4 Embeddings, representations and isotropy

Let `Y` and `V` be hermitian spaces over `E` with `dim Y ≤ dim V`. Prove: (a) there is an isometric embedding `Y ↪ V` exactly when there is one at every place of `K`; in particular (`Y = ⟨c⟩_E`), `V` represents `c ∈ Kˣ`, that is `h(x, x) = c` for some `x ∈ V`, exactly when `V_v` represents `c` at every place; (b) `V` is isotropic exactly when `V_v` is isotropic at every place of `K`.
The proof: (a) for `dim Y = dim V` this is 2a.1. Otherwise, at each place the orthogonal complement `Z_v` of the image of `Y_v` in `V_v` is unique up to isometry (Witt cancellation for hermitian spaces, 2.9.3a(c); at a split place every space is the standard one, by the head of this layer), and `det Z_v = det V_v / det Y_v` is the image of the global class `det V / det Y`, so almost all `Z_v` have trivial determinant class and the product formula holds; 2a.2 gives a hermitian space `Z` over `E` with these localizations, and 2a.1 gives `Y ⊥ Z ≅ V`. (b) A hermitian space is isotropic exactly when it contains a copy of `ℍ` (hyperbolic planes, 2.12.1; at a split place, the head of this layer), over `E` and over every `E_v`; so for `dim V ≥ 2`, (b) is (a) with `Y = ℍ`, and in dimension at most one both sides are false (Checks).
(Source: Landherr 1936, for the representation of numbers and of zero, and also of one form by another; Scharlau 1985, Chapter 10.)
*Needs:* 2a.1, 2a.2; 2.9.3a (Witt cancellation for hermitian spaces), 2.12.1 (hyperbolic planes), the standard form over the split algebra (head of this layer).
**Checks.**

- Over `ℚ(i)/ℚ`, `⟨1, 1, −1⟩_E` is isotropic and `⟨1, 1, 1⟩_E` is not, being positive definite at the real place.
- Over `ℚ(i)/ℚ`, `⟨1⟩_E` represents exactly the norms, the sums of two rational squares; it does not represent `3`, and not at the place `3`, where `3` is not a norm from `ℚ_3(i)`.
- A line `⟨a⟩_E` is anisotropic over `E` and at every place, a split place included: there `h(x, x) = 0` forces a zero component of `x`, so `E_v x` is not free of rank one.

### 2a.5 Subspaces up to the unitary group

Let `V` be a hermitian space over `E`. Prove that two subspaces `Y, Y′ ⊆ V` on which `h` is nondegenerate satisfy `Y′ = gY` for some `g ∈ U(V)(K)` exactly when `Y_v ≅ Y′_v` at every place of `K`, that is, exactly when they have the same dimension and determinant class and the same signature at every real place inert in `E`.
The proof: an element `g` of `U(V)(K)` restricts to an isometry from `Y` onto `gY`, which gives the forward direction. Conversely, 2a.1 gives an isometry from `Y` onto `Y′`, and Witt's extension theorem for hermitian spaces (2.9.3a(b)) extends it to an element of `U(V)(K)`.
(Source: Witt's extension theorem, Scharlau 1985, Chapter 7, with Landherr's theorem, 2a.1.)
*Needs:* 2a.1; 2.9.3a (Witt's extension theorem for hermitian spaces).
**Checks.**

- In `V = ⟨1, 1, 1⟩_E` over `ℚ(i)/ℚ`, with standard basis `e₁, e₂, e₃`, the lines `E e₁` and `E(e₁ + e₂)` carry `⟨1⟩_E` and `⟨2⟩_E`, which are isometric (`2 = N(1 + i)`), so some `g ∈ U(V)(ℚ)` maps the first onto the second. The line `E(e₁ + e₂ + e₃)` carries `⟨3⟩_E` and lies in another orbit: its determinant class differs from that of `E e₁` at `3`.

### Examples

Over `ℚ(i)/ℚ`, `⟨1, 1⟩_E ≅ ⟨1, 2⟩_E`, while `⟨1, 1⟩_E` and `⟨1, 3⟩_E` differ at `3`; over `ℚ(√−3)/ℚ`, `⟨1, 1⟩_E` and `⟨1, 2⟩_E` are positive definite and not isometric (2a.1). Over `ℚ(√−3)/ℚ`, `⟨1, 2⟩_E` realizes nontrivial local classes at `2` and at `3`, whose product is `1` (2a.2). Over `ℚ(i)/ℚ`, `⟨1, 1, −1⟩_E` is isotropic and `⟨1, 1, 1⟩_E` is not (2a.4).

### Dependencies

GlobalQuadraticForms 4.1 (item 3: the localized product formula and the sign prescription with a prescribed second argument), 4.3 and 6.3, and its 6.1 in a Check of 2a.1; Tau Ceti's weak approximation; and, from Layer 2, the theory of hermitian forms over a field and over a local field of §§2.9 and 2.12 (Witt's theorems 2.9.3a, hyperbolic planes 2.12.1, Jacobson's theorem 2.12.2, the determinant class 2.9.2, the classification over a nonarchimedean local field 2.12.3, the normalized sign 2.12.4).

## Layer 3: Representation densities, mass and theta coefficients

This layer counts. Over a finite field with an involution it counts hermitian representations and embeddings (3.1); over an unramified quadratic extension of a nonarchimedean local field it defines the hermitian local representation density as a limit of normalised finite-level counts, with the empty-generic-fibre branch made explicit, constructs the normalised Siegel polynomial `D_L` and proves the Cho–Yamauchi overlattice formula and the functional equation (3.2). Over a totally real number field it proves finiteness of definite stabilizers and of the class set of a definite genus, defines the mass of a genus as a weighted class sum, identifies it with an adelic volume quotient under explicitly fixed Haar measures, and states the mass formula for the genus of maximal integral lattices with its exact local table (3.3). For hermitian lattices over a nonarchimedean local field of characteristic zero it defines the local densities at every place, with their values by the Jordan type at the split, unramified and ramified nondyadic places (3.2.8, 3.2.9). The theta series of a positive definite ℤ-lattice and its coefficients are defined in 3.4; their modularity is not.

### 3.1 Hermitian representation counts over finite fields

Define `hermitianRepresentationCount` (3.1.1): for a finite commutative star ring A and hermitian Gram matrices G of size m and B of size n, count all m×n matrices X with XᴴGX=B. This is a finite count of form-preserving maps, including noninjective maps when the source form is degenerate.
m,n may be zero; star is part of the input. The target space is rank m and the represented/source lattice is rank n.
The basic theory includes finite cardinality of XᴴGX=B; the empty source has count 1; Invertible source/target coordinate changes induce a bijection of representation sets.
(Source: Li–Zhang2019v3, §3.1, definition of `Rep_{M,L}`, physical p.15.)
*Needs:* Mathlib `Matrix.conjTranspose`.
**Checks.**

- Over Z/3 with trivial star, m=n=1, G=B=1 gives 2 maps.
- With G=1,B=0 over Z/3 the count is 1: the zero map.
- For n=0 there is one empty-column representation, for every ambient rank.

Define `hermitianEmbeddingCount` (3.1.2): for the same finite matrices, count solutions XᴴGX=B whose associated A-linear map `A^n→A^m` is injective. Over finite fields this is equivalent to column rank n; with a degenerate source it is stronger than the representation equation.
The finite-field formula uses the extension `F_{q²}/F_q` with its nontrivial involution. Injectivity is not substituted by invertibility unless m=n.
The basic theory includes finite count with the actual injectivity condition; count is 1 for n=0; Embedding count is at most representation count; over a field with nonsingular source, every representation is injective.
(Source: Li–Zhang2019v3, Proof of Theorem 3.5.1, physical p.18, finite hermitian isometries.)
*Needs:* 3.1 `hermitianRepresentationCount`.
**Checks.**

- Over Z/3, G=1,B=0 at rank one gives 0 embeddings but 1 representation.
- For an empty source the unique map is injective and the count is 1.
- When n>m over a field the embedding count is zero.

3.1.3. Prove `finite_hermitian_isometry_formula`: for an n-dimensional `F_{q²}/F_q`-hermitian source with radical dimension a and a nondegenerate m-dimensional target, m≥n, the number of injective isometries is `q^{n(2m−n)} ∏_{i=0}^{n+a−1}(1−(−q)^{i−m})`.
q is a prime power ≥2; the involution is `x↦x^q`. Count embeddings, not all maps from a degenerate source.
(Source: Li–Zhang2019v3, Proof of Theorem 3.5.1, physical p.18.)
*Needs:* 3.1 `hermitianEmbeddingCount`.
Prove `finite_hermitian_norm_fiber` first: every nonzero fixed-field norm value has q+1 preimages, from the cyclic multiplicative group of `F_(q²)` and the exponent q+1 norm map. Count vectors of each norm by induction in an orthogonal basis, obtaining `|U_r(q)|=q^{r(r−1)/2}∏_(j=1)^r(q^j−(−1)^j)`. Split the source into a nonsingular (n−a)-space and its radical. Witt extension and orbit–stabilizer count the embeddings of the first summand into the target. In its orthogonal complement count ordered independent totally isotropic a-frames: at each step pass to the perpendicular quotient by the previously chosen isotropic space and retain the q-powers for lifts. Multiply these factors and simplify to the displayed formula. Prove the recurrence with its zero factors as well: when n+a>m, the product contains i=m and vanishes, recording the impossible isotropic-frame dimension. The zero source and the zero radical start the induction. The involution is the q-power Frobenius; an arbitrary star ring is insufficient. This is the finite-field part of Li–Zhang's proof, with its group and frame counts exposed rather than inferred from a local-density limit.
**Checks.**

- n=m=1,a=0 gives q+1 norm-one elements.
- n=m=1,a=1 gives 0 embeddings.
- n=0,a=0 gives the empty product 1.
- With q=2 and the square-Frobenius involution on F₄, the norm fibers over 1 and 0 have respectively 3 and 1 elements. Embeddings of a unit line into the unit hermitian spaces of dimensions 1, 2 and 3 have counts 3, 6 and 36. These are field counts; Z/4 with the identity involution does not meet the hypotheses.

### 3.2 Local densities and Siegel polynomials

**Representation charts and stabilization.** Let F/F₀ be an unramified quadratic extension of nonarchimedean local fields with char(F₀)≠2, and let n≤m. Construct `hermitianRepresentationScheme` over `O_(F0)` for integral hermitian Gram matrices G and B of ranks m and n and the equation `XᴴGX=B`. Its points over an `O_(F0)`-algebra S are matrices over `A=O_F⊗S` satisfying this equation; the involution acts on the `O_F` factor. Define its primitive open `primitiveHermitianRepresentationScheme` by requiring that the n×n minors of X generate the unit ideal of A, equivalently that `X:A^n→A^m` is a split injection with finite-projective cokernel. For any commutative ring A, `hermitianMaximalMinorIdeal X` is the ideal generated by `det(X.submatrix i id)` for all row selections `i:Fin n→Fin m`; repeated rows contribute zero. Prove `hermitianMaximalMinorIdeal_eq_top_iff_split`, the left-inverse criterion `∃Y, YX=1`; `hermitianMaximalMinorIdeal_basisChange`, invariance under invertible source and target matrices; and `hermitianMaximalMinorIdeal_map`, compatibility with extension of scalars along any ring map. For a local A, prove `hermitianMaximalMinorIdeal_eq_top_iff_unit_minor`: the unit-ideal condition is equivalent to one maximal minor being a unit. In particular it recovers the primitive condition over `O_F/π^N`, N≥1, used in the finite-level counts.

Construct the primitive open by removing the finite image of the universal rank-drop locus in `Spec(O_F)×_(Spec(O_(F0))) Rep`. On its complement the minor principal opens cover the quadratic-algebra spectrum. These charts are local over `Spec(A)`; after a split base change different factors can require different minors. Prove arbitrary base change and basis independence for this open immersion. Represent the representation functor by finitely many polynomial equations in 2mn coordinates, with the n² independent hermitian equations. Its API includes the finite-level point/count comparison, basis-change isomorphisms, the primitive open immersion, and generic relative dimension n(2m−n) for nondegenerate G and B. Prove `hermitian_generic_jacobian_surjective` using the derivative Y↦XᴴGY+YᴴGX: over F0, XᴴGX=B is nonsingular, and `Y=XB^−1H/2` maps to a hermitian H. This division occurs over the characteristic-not-two fraction field, not over the integral ring.
(Source: Li–Zhang §3.1, p.15; the fibre/differential construction is the hermitian adaptation of Cho–Yamauchi §3.1, Definition 3.1 and Corollary 3.5, pp.11–13. For the primitive open use the local-ring criterion preceding Cho–Yamauchi Lemma 3.4, p.12, and the maximal-minor ideal with Stacks tags 07Z8 and 07ZA(3), plus the finite-projective criterion 00NX.)
**Checks.**

- The rank-zero source gives the terminal scheme and one primitive point at every finite level.
- A rank-one zero Gram source can have a zero representation, but that point is outside the primitive open.
- Over F4/F2, rank-one unit Gram matrices have three primitive points. The derivative on the diagonal uses the surjective field trace F4→F2, not multiplication by 2.
- For `S=k_(q²)`, the quadratic algebra splits as `A=S×S` with exchange involution. With `e=(1,0)`, `f=(0,1)`, `G=[[0,1],[1,0]]`, `B=[1]` and `X=[e,f]ᵀ`, one has `XᴴGX=1` and `(e,f)X=1`. The minors e,f generate A, although neither is a unit. The row change `[[1,1],[0,1]]` gives `X′=[1,f]ᵀ`, with the corresponding target Gram change; both points are primitive.
- Over the local ring Z/4, the column `(2,1)ᵀ` is primitive and `(2,0)ᵀ` is not. Rank-zero minors have determinant 1.

Prove `hermitian_count_stabilizes`: for integral nondegenerate G and B with n≤m, there is N0 such that `#Rep(O_(F0)/π^(N+1))=q^{n(2m−n)}#Rep(O_(F0)/π^N)` for every N≥N0. Give a separate compact-chart proof for arbitrary nonsingular integral target: the exact integral solution set is compact; the Jacobian right inverse above has bounded denominators (depending on v(2) and v(det B)). A multivariate quadratic Hensel construction yields finitely many disjoint residue charts on which the Gram map has an invertible transverse differential after fixed coordinate scalings. The chart's n(2m−n) free coordinates yield exactly `q^d` more residue points per level once those scalings are absorbed. Compactness also shows all sufficiently accurate approximate solutions lie in these charts: otherwise a convergent subsequence produces an uncovered exact solution. The empty branch is 3.2.3. State and prove the chart lifting, uniform denominator bound and finite chart cover as the intermediate obligations of this target; generic smoothness alone does not count reductions. This proves a finite rational, eventually constant normalized sequence, including when v(2)>0.
(Source: the fibre measure and lattice-coordinate normalization of Cho–Yamauchi §3.1, Definition 3.1, pp.11–12; explicit quadratic Hensel/chart argument specialized here to Li–Zhang's representation functor, §3.1, p.15.)

**Primitive smooth count and saturation decomposition.** Prove `primitive_hermitian_smooth_count` for a self-dual target `I_m`: the primitive Gram morphism is smooth over `O_(F0)`, including dyadic places. On its special fibre, injectivity of X and nondegeneracy of G make Y↦XᴴGY onto all matrices; A↦A+Aᴴ is onto the hermitian matrices, with the diagonal supplied by the trace of the unramified quadratic extension. Lift this trace-surjectivity over `O_(F0)` and apply the Jacobian criterion. Consequently each special-fibre point has `q^{(N−1)d}` points at level N, and the primitive density equals `q^−d` times the finite-field embedding count. Prove `hermitian_saturation_density_sum`: every exact representation of L extends uniquely to a primitive representation of an integral overlattice L′, its saturated preimage in the target, and
`Den(I_m,L)=Σ_(L⊆L′⊆(L′)∨) q^{−2(m−n)length(L′/L)} Den_prim(I_m,L′)`.
The possible L′ are finite submodules of L∨/L. The change-of-variables factor is `q^{−2mℓ}` on Hom coordinates and `q^{2nℓ}` on hermitian-form coordinates. Prove the partition and these determinants before interchanging the finite sum and stabilized counts. Neither the quadratic exponent in Cho–Yamauchi nor the q² residue cardinal is substituted into the normalized hermitian exponent.
(Source: Li–Zhang, Theorem 3.5.1 and proof, pp.17–18; Cho–Yamauchi, Theorem 3.9, Lemma 3.10, Corollary 3.11 and Theorem 3.12, pp.15–16, and equation (3.4), §3.3. The explicit unramified hermitian tangent argument here supplies the dyadic step referenced there to Gan–Yu Lemma 5.5.2 and §9.)

Define `normalizedHermitianCount` (3.2.1): for N≥1 let `A_N=O_F/π^N`, reduce fixed integral source/target Gram matrices of ranks n≤m to `A_N`, and let `q=#k_{F₀}`. Set `a_N=hermitianRepresentationCount(G_N,B_N)/q^{N n(2m−n)}`. Equivalently its numerator is `#Rep_{M,L}(O_{F₀}/π^N)`, because the representation scheme is over `O_{F₀}`; it is not `#Rep_{M,L}(A_N)`. The denominator uses q, not q².
The finite-count normalization takes the finite ring `A_N`, `q` and `N` as parameters and is total (with `q ≥ 2` the denominator is nonzero); the identification `A_N = O_F/π^N` with `q = #k_{F₀}` is a hypothesis of every theorem about it.
F/F₀ is unramified quadratic and F₀ is a nonarchimedean local field of characteristic different from 2. The generic representation scheme is nonempty with dimension n(2m−n). This sequence does not by itself assert convergence.
The basic theory includes finite count divided by `q^{N n(2m−n)}`; the empty-source count is 1; integral invertible basis changes preserve every normalized count.
(Source: Li–Zhang2019v3, §3.1 local density definition, physical p.15.)
*Needs:* 3.1 `hermitianRepresentationCount`, 2.7 `IntegralHermitianLattice.ofCarrier`.
**Checks.**

- For n=0 the normalized count is 1 at every level.
- For m=n=1 the exponent is N, not 2N.
- A generic empty representation problem is not treated as a smooth nonempty scheme of the stated dimension.
- At `N = 0` the normalization is trivial: for `x² = 1` over `ℤ/3` the value is the raw count `2`, and at `N = 1` it is `2/3`.

Construct `hermitianLocalDensity` (3.2.2): In the stated unramified local-field setting, Den(M,L) is the limit of normalized finite-level representation counts. For nonempty generic fibre use its specified dimension and the source existence theorem. For empty generic fibre set Den(M,L)=0; eventual emptiness of the finite-level counts proves agreement with the limit for any fixed exponent. Its finite value and integral-basis independence are part of the construction.
The unramified analytic density branch allows residue characteristic 2; geometric §3.4 hypotheses are not assumed throughout §3. Haar measures on lattice coordinates assign volume 1 to the integral coordinate lattice before any self-dual Fourier normalization is applied.
The basic theory includes the proved limit of normalized counts; the normalized sequence tends to the stated density; integral isometries preserve the density; an empty generic representation fibre has density zero.
(Source: Li–Zhang2019v3, §§3.1–3.2, physical pp.15–16.)
*Needs:* 3.2.1 `normalizedHermitianCount`, `hermitianRepresentationScheme`, `hermitian_count_stabilizes`, 3.2.3. Define the density as the eventual normalized rational value, then prove the stated real-limit characterization; a bare choice of a real limit is not the construction.
**Checks.**

- Density of the empty source is 1.
- The denominator and measure use `q=#k_{F₀}`; substituting q² changes the limit.
- A ramified quadratic extension cannot reuse the unramified formula without a new theorem.
- An empty generic representation fibre has density zero, although initial finite reductions can still admit solutions.

3.2.3. Prove that for complete discrete valuation fields in the stated unramified hermitian setting, if the generic representation scheme Rep(M,L)(F0) is empty, there is N0 such that every integral Gram representation count modulo `pi^N` is zero for N>=N0. Consequently every fixed-power normalized count is eventually zero and its limit is zero.
The unramified analytic density branch allows residue characteristic 2; geometric §3.4 hypotheses are not assumed throughout §3. Haar measures on lattice coordinates assign volume 1 to the integral coordinate lattice before any self-dual Fourier normalization is applied.
(Source: Li–Zhang2019v3, Li–Zhang §3.1, physical p.15, definition of the count.)
*Needs:* 3.1 `hermitianRepresentationCount`.
**Checks.**

- For a rank-one target of norm 1 and source of norm pi, reduction modulo pi has a zero-vector solution, while modulo `pi^2` no solution can have norm of valuation one. Generic emptiness implies eventual zero, not zero at every finite level.

Construct `normalizedSiegelPolynomial` (3.2.4): for an integral nondegenerate unramified hermitian lattice L of rank n, first define `D_L∈Z[X]` by the finite overlattice sum of 3.2.6, using the weight of 3.2.5. Then prove `D_L((−q)^−k)=Den(⟨1⟩_{n+k},L)/Den(⟨1⟩_{n+k},⟨1⟩_n)` for every integer k≥0. The denominator is `∏_{i=1}^n(1−(−q)^−i(−q)^−k)`, which is nonzero for q≥2. Uniqueness follows from the infinitely many distinct points `(−q)^−k` over Q, rather than being assumed in the construction.
q≥2 and the extension is unramified quadratic. The interpolating polynomial and its integral coefficients require a proof, not a generic choice of a function through finitely many values.
The basic theory includes the integral normalized density polynomial; evaluation at `(−q)^−k` to recover the specified density ratio; polynomial equals 1 for a self-dual lattice; integral hermitian isometries preserve the polynomial.
(Source: Li–Zhang2019v3, §3.2, physical p.16.)
*Needs:* 3.2.5 `choYamauchiWeight`, 2.7 integral overlattices and their finite dual quotient, `primitive_hermitian_smooth_count`, `hermitian_saturation_density_sum`, 3.1 `finite_hermitian_isometry_formula`. The primitive count factor is the self-dual denominator times `m_q(t(L′);(−q)^−k)`; the saturation factor is `((−q)^−k)^{2ℓ}`. Thus the finite sum proves interpolation and integral coefficients without using interpolation to define its summands. Hironaka's polynomial-existence theorem is not an additional unproved input to this route.
**Checks.**

- For a rank-one lattice with valuation a, `D_L(X)=Σ_{i=0}^a(−X)^i`.
- A self-dual lattice has polynomial 1.
- Using `q^−k` instead of `(−q)^−k` loses the alternating sign.

Define `choYamauchiWeight` (3.2.5): for q≥2 and a∈N define `m_q(a;X)=∏_{i=0}^{a−1}(1−(−q)^i X)` in Z[X], with empty product `m_q(0;X)=1`. The derivative weight is `−m_q(a;X)′` at X=1; for a=0 it is 0, and for a≥1 it is `∏_{i=1}^{a−1}(1−(−q)^i)`.
The negative base is in Z before taking powers. Polynomial empty weight 1 and derivative empty weight 0 are distinct.
The basic theory includes the integral polynomial finite product; empty polynomial weight is 1; `m(a+1;X)=m(a;X)(1−(−q)^a X)`; the negative derivative at 1 is 0 for a=0 and the stated product for a>0.
(Source: Li–Zhang2019v3, §3.5 before Theorem 3.5.1, physical p.17.)
*Needs:* Mathlib `Polynomial`, `Polynomial.derivative`.
**Checks.**

- `m_q(0;X)=1`, derivative weight 0.
- `m_q(1;X)=1−X`, derivative weight 1.
- `m_q(2;X)=(1−X)(1+qX)`, derivative weight 1+q.

3.2.6. Prove `D_L(X)=Σ_{L⊆L′⊆(L′)∨} X^{2 length_{O_F}(L′/L)} m_q(t(L′);X)`, summing over integral overlattices of L. The sum is finite because every such L′ lies between L and L∨.
Unramified quadratic extension of a local field of characteristic different from 2, including dyadic residue characteristic in this analytic statement. Length is over `O_F`; t is the number of positive fundamental invariants.
(Source: Li–Zhang2019v3, Theorem 3.5.1 and proof, physical pp.17–18.)
*Needs:* 3.2.4's finite-sum construction, `primitive_hermitian_smooth_count`, `hermitian_saturation_density_sum`, 3.1 `finite_hermitian_isometry_formula`. This identifies the already constructed finite-sum polynomial with the normalized density polynomial; it does not construct a second polynomial or feed cyclically into its own definition.
**Checks.**

- For valuation-one rank one, D=1−X and the negative derivative is 1.
- For valuation-three rank one, D=1−X+X²−X³ and the negative derivative is 2.
- A self-dual L contributes just L with type 0 and polynomial 1.

3.2.7. Prove that for integral nondegenerate L, `D_L(X)=(−X)^{val(L)}D_L(X^−1)`, interpreted in the Laurent polynomial ring. If val(L) is odd then `D_L(1)=0`.
The val(L) parity and the negative sign are retained.
(Source: Li–Zhang2019v3, §3.2 (3.2.0.2), physical p.16.)
*Needs:* 3.2 `normalizedSiegelPolynomial`, 2.7 `HermitianLatticeInvariants.ofDualQuotient`, `hermitian_spherical_weyl_equation` and `hermitian_siegel_integral_comparison` below. Follow Hironaka's original functional-equation proof, not an inference from polynomial existence. After the spherical equation, divide out the explicit self-dual Euler polynomial, change its variable to X, and use interpolation at infinitely many `(−q)^−k` to identify its polynomial with 3.2.4. Use `hermitian_siegel_density_transform` below for the exact variable conversion; it supplies the determinant sign as well as the power of X.
**Checks.**

- Rank-one D=1−X at valuation 1 satisfies `D(X)=−X D(X^−1)`.
- At valuation 2, D=1−X+X² and D(1)=1, so the odd-valuation vanishing does not extend to even valuation.

**Spherical-function proof of the Siegel equation.** For nonsingular `T=Tᴴ∈M_n(F)`, define `hermitianSiegelIntegral` as `b_T(t)=∫_(Herm_n(F))ν(R)^(−t)ψ(tr(TR))dR`, where ψ has conductor `O_(F0)`, the integral hermitian lattice has Haar volume one, and `ν(R)=q^(Σ_j e_j)` for the negative elementary divisors `π^(−e_j)` of R. Matrix trace tr(TR) lies in F0; no extra extension trace is inserted. Construct `hermitianSphericalFunction` on `X_T={X∈M_(2n,n)(F):XᴴH_nX=T}`, `H_n=[[0,I],[I,0]]`, modulo the right U(T) action. Write X₂ for its lower n×n block and `f_i(X)=det((X₂T^(−1)X₂ᴴ)_(1..i,1..i))`. Define `ω_T(X;s)=∫_K∏_i |f_i(kX)|^(s_i+ε_i)dk` over the nonvanishing locus, with Haar(K)=1, `ε_i=−1+πi/log q` for i<n and `ε_n=−1/2+πi/log q`. The domain `Re(s_i)≥−Re(ε_i)` gives absolute convergence. In z variables, `s_i=−z_i+z_(i+1)` for i<n and `s_n=−z_n`. The API includes invariance under K and right U(T), change of integral basis, the relative-invariant transformation under the upper-triangular Borel, and rational continuation in `q^(s_i)`. For `b_T`, Re(t)>2n is a sufficient convergence domain. These are actual integrals, not functions with an equation stored as a field.
(Source: Hironaka, *Spherical functions on U(2n)/(U(n)×U(n)) and hermitian Siegel series*, arXiv:0904.4304v3, §§1 and 5, equations (1.2), (1.4), (5.1)–(5.3), pp.2–5 and 27–29.)
**Checks.**

- With n=0 the matrix spaces are points and the normalized integral is 1.
- The nonsingular unit lattice gives normalized polynomial 1, including at residue cardinal q=2.
- Changing the conductor without changing the Haar and lattice normalization changes the integral comparison; it is not the same input data.

Prove `hermitian_spherical_weyl_equation`: for `W=S_n⋉{±1}^n` acting on z and every σ∈W, `ω_T(X;z)=Γ_σ(z)ω_T(X;σz)` as rational functions. Here

```text
Γ_σ(z) = ∏_(α=e_i±e_j, i<j, σα negative)
             (1−q^(⟨α,z⟩−1))/(q^⟨α,z⟩−q^(−1)).
```

The long-root reflection `z_n↦−z_n` has factor one. First prove the simple-reflection equations by the rank-one hermitian integral and determinant relative invariant; the cocycle relation `Γ_(σ₂σ₁)(z)=Γ_σ₂(σ₁z)Γ_σ₁(z)` and the root inversion set then give the product. Identities are rational/meromorphic identities; a pole is not assigned a finite integral value.  Prove `hermitian_siegel_integral_comparison` by Fourier inversion on the hermitian matrix space, the determinant zeta integral on `M_n(O_F)`, and the finite K-orbit decomposition of the integral representation space. The long Weyl element sends t to 2n−t and yields the Siegel integral equation of Hironaka Theorem 5.6. Its elementary gamma factors cancel to the normalized equation above. The proof targets are the simple-reflection equations, their cocycle product, the Fourier/fibre integral comparison, and the determinant zeta evaluation; none is supplied by a generic density limit.
(Source: Hironaka, Theorem 2.3, p.10, and proof through p.14, Theorem 2.6, p.15, and Corollary 2.7, p.16, Lemma 5.1, Theorem 5.2 and Proposition 5.3, pp.28–29, and Theorem 5.6 and proof, pp.31–32. This preprint numbers the theorem 5.6; Li–Zhang cites the published theorem as 5.3.)

Prove `hermitian_siegel_density_transform`: with a=val(det T), `f_n(Y)=∏_(i=0)^(n−1)(1−(−q)^iY)`, and `g_T(q^(−t))=b_T(t)/f_n(q^(−t))`, one has

```text
D_L(X)=g_T((−q)^(−n)X),
g_T(Y)=(−1)^(a(n−1)) q^(an) Y^a g_T(q^(−2n)Y^(−1)).
```

The second equality follows from Hironaka's Theorem 5.6 after cancelling `f_n`. For the first, finite Fourier orthogonality on `Herm_n(O_F/π^N)` identifies the representation count with the integral-character average of its Gram equation. Integrate the rows of `I_(n+k)` separately: the unramified norm Gaussian on a diagonal coefficient of negative valuation e contributes `(−q)^(−e)` per row; unit coefficients contribute one. Hermitian diagonalization over F0 and integral changes of basis separate the elementary divisors. Taking N beyond the count-stabilization threshold gives `g_T((−q)^(−(n+k)))` times the self-dual density. Thus both polynomials agree at all `X=(−q)^(−k)`, and polynomial uniqueness gives the first equality. The three integral identities below supply this conversion with its measure calculation. Applying `Y=(−q)^(−n)X` to the second formula gives `(−X)^a`: `(−1)^(a(n−1))q^(an)(−q)^(−na)=(−1)^a`. (Hironaka Theorem 5.6 and Remark 5.7, pp.31–32; Li–Zhang §3.1–§3.2, pp.15–16, for the density normalization.)

**Checks.**

- For n=1 and valuation a=1, `g_T(Y)=1+qY` and `D_L(X)=1−X`. The substitution `q^(−n)X` instead of `(−q)^(−n)X` fails this control.
- For n=1,a=2, `g_T(Y)=1+qY+q²Y²` and `D_L(X)=1−X+X²`; the functional equation has positive sign. For a=0 both normalized polynomials are one.
- In the empty rank, `f₀=g_T=D_L=1` and all matrix integrals are over a point. In rank one the long-root Weyl reflection has Γ=1 even at dyadic residue cardinality q=2.

Prove `unramified_hermitian_norm_gaussian`: with `Haar(O_F)=1`, an additive character ψ of F0 of conductor `O_(F0)`, an unramified quadratic extension F/F0 and a unit `u∈O_(F0)×`,

```text
∫_(O_F) ψ(u π^(−e) N_(F/F0)(x)) dx = (−q)^(−e)       (e≥0).
```

For e=0 the character is trivial on the integral norm. For e=1, reduce modulo π; each nonzero norm fibre has q+1 elements and the zero fibre has one, so additive-character orthogonality makes the sum −q, divided by q². For e≥2, split x into a residue class modulo π. In a nonzero class the norm derivative is the surjective trace map multiplied by a unit, so averaging the last digit makes that class contribute zero. In the zero class x=πy gives q⁻² times the integral with e−2. This proves the stated sign and power, including q=2. The trace-surjectivity step uses the unramified extension; it cannot be applied to a ramified quadratic extension. (Deduction from the norm fibres of 3.1 and the unramified trace map; compare the Fourier normalization in Hironaka §5, Lemma 5.1 and Theorem 5.2, pp.27–29.)

Prove `hermitian_finite_fourier_count`: put m=n+k, `A=I_m`, T integral hermitian of rank n, and let `C_N` count `X∈M_(m,n)(O_F/π^N)` with XᴴX=T modulo `π^N`. Normalize dX and dR so their integral coordinate lattices have measure one. The trace pairing on `Herm_n(O_F)` is self-dual for ψ: diagonal coordinates use ψ on F0 and off-diagonal coordinates use `ψ∘Tr_(F/F0)`, whose different is the unit ideal. Finite character orthogonality gives

```text
q^(−N(2mn−n²)) C_N
  = ∫_(π^(−N) Herm_n(O_F)) ψ(−tr(TR))
       (∫_(M_(m,n)(O_F)) ψ(tr(R XᴴX)) dX) dR.
```

This is a finite sum of integrals constant on the integral R cosets; no interchange of nonconvergent infinite integrals is used. Diagonalize integral hermitian matrices over the unramified extension by integral congruence, permitting negative diagonal valuations, and apply the one-row Gaussian m times. A diagonal factor with negative valuation e contributes `(−q)^(−me)`, while an integral factor contributes one. Thus the inner integral is `(−1)^(m Σe_j)ν(R)^(−m)`. This also specifies the imaginary part of Hironaka's parameter: `q^(−t)=(−q)^(−m)`, rather than `q^(−t)=q^(−m)`. (The finite Fourier argument is the density counterpart of Hironaka's Lemma 5.1 and Theorem 5.2, pp.27–29; its counting normalization is Li–Zhang §3.1, p.15.)

Prove `hermitian_stabilized_fourier_density`: for k≥0 take the limit of these compact-domain Fourier integrals using the density-stabilization theorem of 3.2. The resulting `b_T` value is understood by rational continuation when its defining integral is not absolutely convergent. Identify that continued value by first proving the equality in the absolutely convergent range m>2n, then identifying the rational functions at infinitely many such integers m=n+k. Dividing by `f_n((−q)^(−m))` gives the density ratio at every k≥0 through the already constructed polynomial and the stabilized count, rather than an unproved exchange of limits at m=n. The distinct interpolation points accumulate at zero and `f_n` is nonzero on them. (Hironaka Corollary 5.4, Remark 5.5 and Theorem 5.6, pp.29–32; Li–Zhang §3.2, p.16.)

**Checks.**

- For q=2 the one-row integral at e=0,1,2 is 1, −1/2, 1/4. The positive base q⁻ᵉ fails at e=1.
- For n=m=1 over F₄, modulo π the equation N(x)=1 has three solutions. Its normalized count is 3/2: the two R residues give 1+(−1)(−1/2)=3/2. For T=0 there is one solution and the same calculation gives 1−1/2=1/2. Omitting the `q^(Nn²)` Fourier factor would give 3/4 instead.
- For n=0 both sides of the finite identity and the density ratio are one for every N,m. A ramified quadratic extension lies outside the trace-self-duality hypothesis; its different changes the Fourier lattice.

Keep two proof branches. `hermitian_siegel_functional_equation_charZero` applies Hironaka's p-adic proof, including dyadic residue characteristic. `hermitian_spherical_equalCharOdd` transports that proof to equal positive characteristic different from two: construct the unramified quadratic basis, verify trace/norm surjectivity and the rank-one integral identities, and repeat the simple-reflection and Fourier calculations over that local field. In this branch 2 is a unit, so the basis (1,(1+√ε)/2) and the determinant-character argument are valid; no mixed-characteristic analytic comparison or characteristic-zero lifting is assumed. This is a proof adaptation required by Li–Zhang's characteristic-not-two scope, rather than a claim that Hironaka states the larger scope. Equal characteristic two remains excluded.

3.2.8. Define the local densities of a hermitian lattice at every finite place. In the setting of 2.7.4 with `F₀` a nonarchimedean local field of characteristic zero and F a quadratic field extension of `F₀` or the split algebra `F₀ × F₀`, with π, q and `O_F` as there, let L be an integral lattice (`𝔰(L) ⊆ O_F`) of rank n in a hermitian space `(V, H)`, `k ≤ n`, and `T ∈ Herm_k(F)` nondegenerate, `Herm_k` denoting the hermitian `k × k` matrices. Let `Herm(V)` be the `F₀`-space of hermitian forms on V, `Herm(L) = {S ∈ Herm(V) : S(L, L) ⊆ O_F}`, and for `X = (x₁, …, x_k) ∈ L^k = Hom(O_F^k, L)` let `T_X = (H(x_i, x_j))_{i,j}`. Prove that the sequences
`q^{−Nn²}·#{X ∈ End(L)/π^N End(L) : H(X·, X·) ≡ H mod π^N Herm(L)}` and
`q^{−N(2nk − k²)}·#{X ∈ Hom(O_F^k, L)/π^N Hom(O_F^k, L) : T_X ≡ T mod π^N Herm_k(O_F)}`
are well defined, the congruences depending only on the classes of X, and eventually constant, and define the local densities `β(L)` and `α(L, T)` as their limits. Prove that `β(L) = α(L, T_B)` for the Gram matrix `T_B` of any `O_F`-basis B of L; that both densities are invariant under isometries, and `α(L, T) = α(L, A^*TA)` for `A ∈ GL_k(O_F)`; that when `F/F₀` is unramified and T is integral they agree with the density of 3.2.2 (`hermitianLocalDensity`); and that `α(L, T) = 0` exactly when T is not represented by L, that is, when no `X ∈ L^k` has `T_X = T`.
The proof: in a basis of L with Gram matrix G, `(X + π^NY)^*G(X + π^NY) − X^*GX` lies in `π^N Herm_n(O_F)` because G is integral, so the congruences are conditions on the classes of X; without integrality they are not (Checks). Hensel's lemma for the smooth fibres over the compact open sets of integral points gives the stabilization, as in `hermitian_count_stabilizes`, stated there for an unramified F; the argument works at every place. The basis B identifies `End(L)` with `Hom(O_F^n, L)` and `Herm(L)` with `Herm_n(O_F)`, which gives `β(L) = α(L, T_B)`.
(Source: Kirschmer 2016, Definition 4.2.2, pp. 50–51, where `β(L)` is written as a point count of the stabilizer scheme of L; Gan–Yu 2000; Braun 1941, for local densities as limits of normalized congruence counts.)
*Needs:* 2.7.4; 3.1.1 `hermitianRepresentationCount`, 3.2.2 `hermitianLocalDensity`, `hermitian_count_stabilizes`.
**Checks.**

- If `F/F₀` is ramified with q odd, `L = O_F` with `H(x, y) = x̄y`, `n = k = 1` and `T = 1`: the solutions of `xx̄ ≡ 1` modulo `π^N` number `2q^N`, so `β(L) = 2`.
- The normalization uses q, not q²: if `F/F₀` is unramified and `n = 1`, `β(O_F) = 1 + q^{−1}`.
- The counts need an integral form. Over `ℚ_3(i)` let `L = O_F` with `H(x, y) = x̄y/3`. The elements `1` and `1 + 3^N` have the same class modulo `3^N End(L)`, but the Gram entry of `H(X·, X·) − H` is `0` for `X = 1` and `2·3^{N−1} + 3^{2N−1}`, of valuation `N − 1`, for `X = 1 + 3^N`: the congruence is not a condition on classes.

3.2.9. Prove the values of the local densities of 3.2.8 by the Jordan type at the split, the unramified and the ramified nondyadic places. In the setting of 3.2.8, let `χ = χ_{F/F₀}` be the quadratic character of 2.12.4, trivial when F is split. For an integer k, `L(s, χ^k)` is `(1 − q^{−s})^{−1}` for even k, and for odd k it is `(1 − q^{−s})^{−1}`, `(1 + q^{−s})^{−1}` or `1` according as F is split, `F/F₀` is unramified, or `F/F₀` is ramified; put `β^⋆(m) = ∏_{k=1}^{m} L(k, χ^k)^{−1}` for `m ≥ 0`. Let L be an integral lattice of rank n.
(a) Let F be split or `F/F₀` unramified (every residue characteristic), and let L have the Jordan type (2.7.5(b)) with scales `𝔓^{a_i}` and ranks `n_i`, `0 = a₀ < a₁ < ⋯ < a_m` (`n₀ = 0` allowed); put `w(L) = Σ_{i,j} min(a_i, a_j)n_in_j`. Then `β(L) = q^{w(L)}∏_{i ≥ 0} β^⋆(n_i)`. In particular a unimodular L has `β(L) = β^⋆(n)`, and if `F/F₀` is unramified and `L = M ⊥ N` with M unimodular of rank `n − 1` and N a `πO_F`-modular line, `β(L) = (q + 1)∏_{k=1}^{n−1}(1 − (−q)^{−k})`.
(b) Let `F/F₀` be ramified, q odd and L unimodular. Then `β(L) = q^{−n(n−1)/2}·|O(L/𝔓L)(k_{F₀})|`, O being the orthogonal group of the residue form of 2.7.6(b). Explicitly, `β(L) = 2∏_{j=1}^{r}(1 − q^{−2j})` for `n = 2r + 1`; for `n = 2r` with `r ≥ 1`, `β(L) = 2(1 − q^{−r})∏_{j=1}^{r−1}(1 − q^{−2j})` if the residue form is split (hyperbolic) and `β(L) = 2(1 + q^{−r})∏_{j=1}^{r−1}(1 − q^{−2j})` if not; for `n = 0`, `β = 1`, the value of `q^{−n(n−1)/2}·|O(L/𝔓L)(k_{F₀})|` at `n = 0`. The residue form is split exactly when `(−1)^r det L` is a square in `k_{F₀}`, that is, when `sgn(V) = 1` (2.12.4).
The proof: Gan and Yu construct a smooth model of the stabilizer of L and count the points of its special fibre (Kirschmer 2016, Theorem 4.2.4). An elementary route: (a) for unimodular L the Gram map is smooth at the points of `U(L)`. At an unramified place, dyadic places included, this is `primitive_hermitian_smooth_count`, which reduces `β(L)` to the order of the unitary group over `k_{F₀}` (3.1.3). At a split place `L = (Λ, Λ^*)` (2.7.6(a)); in dual bases the Gram map is `(X₁, X₂) ↦ X₂^tX₁` on pairs of matrices over `O_{F₀}`, every solution has `X₁` invertible modulo π, where the differential is onto, and the count is the order of `GL_n(k_{F₀})`. For general L, the congruence for `π^aH` modulo `π^N` is that for H modulo `π^{N−a}`, so the density of a rank-r lattice for the form `π^aH` is `q^{r²a}` times that for H; and `β(L₀ ⊥ L′) = β(L₀)β(L′)` for `L₀` unimodular and `𝔰(L′) ⊆ 𝔓`: in a basis adapted to `L₀ ⊥ L′` the congruences for the blocks are solved by Hensel's lemma, the trace of `O_F` being onto `O_{F₀}`, and the counts multiply. Apply the scaling to `⊥_{i ≥ 1}L_i` with `a = a₁`, split off the constituent that becomes unimodular, and induct on m, using `min(a_i, a_j) = a₁ + min(a_i − a₁, a_j − a₁)` for `i, j ≥ 1`. (b) The differential `Z ↦ Z + Z^*` of `X ↦ X^*GX` (G a Gram matrix of L) is onto `Herm_n(O_F)` because 2 is a unit; the stabilizer scheme `X^*GX = G` is smooth, with special fibre an extension of the orthogonal group of the residue form by a vector group of dimension `n(n + 1)/2`; count its points. `|O^±_m(k_{F₀})| = 2|SO^±_m(k_{F₀})|` for `m ≥ 1` because q is odd, and `|SO^±_m(k_{F₀})|` is 3.3 `finiteOrthogonalOrder`.
(Source: Gan–Yu 2000, Theorem 7.3, as quoted in Kirschmer 2016, Theorem 4.2.4 and Lemma 4.2.5, pp. 52–53; Hironaka 1998, for the unramified places.)
*Needs:* 3.2.8, 2.7.5, 2.7.6, 2.12.4; 3.1.3, `primitive_hermitian_smooth_count`, 3.3 `finiteOrthogonalOrder`.
**Checks.**

- Over `ℚ_3(√−3)` (ramified, q = 3), (b) gives `β(⟨1⟩) = 2`, `β(⟨1, 1⟩) = |O_2^−(𝔽_3)|/3 = 8/3`, `β(⟨1, 2⟩) = |O_2^+(𝔽_3)|/3 = 4/3` and `β(⟨1, 1, 1⟩) = 2(1 − 1/9) = 16/9`; the values in rank two are the stabilized counts `216, 17496` and `108, 8748` of 3.2.8 modulo 3 and 9.
- Over the unramified `ℚ_2(√−3)/ℚ_2` (q = 2), (a) gives `β(⟨1⟩ ⊥ ⟨2⟩) = 9/2` and `β(⟨1, 1⟩) = |U_2(𝔽_2)|/16 = 9/8`. Enumerating the matrices for `⟨1, 2⟩` gives `48` modulo 2 (normalized `3`: not yet stable), and `1152` modulo 4 and `18432` modulo 8, both normalized `9/2`. For `⟨1⟩ ⊥ ⟨2⟩ ⊥ ⟨4⟩` the normalized counts modulo 8 and 16 are both `108 = 2^5·(3/2)^3`.
- At a split place with `q = 3`, `β(⟨3, 9⟩) = 108` and `β(⟨1, 9⟩) = 4`.

### 3.3 Finite stabilizers, genus classes and mass

The shared inputs for `OrthogonalTamagawaAndLatticeMass` are `orthogonalTamagawa_two`, `orthogonalPinnedGaugeJacobian`, `compactOrthogonalGaugeVolume`, `smoothMaximalOrthogonalModel`, `maximalOrthogonalReductiveQuotient_type`, `smoothOrthogonalCongruenceKernel` and `orthogonalCanonicalLocalVolume`. Their number-field and complete-local-field statements include the rational specializations. The smooth-model and local-volume targets require a maximal integral lattice; they supply no arbitrary-lattice dyadic formula.

**Trace lattice and its number-ring action.** Construct `numberRingTraceForm` for an integral quadratic lattice L over `O_F` by `Q_Z(x)=Tr_(F/Q)(Q(x))`. Construct `traceLatticeRealComparison` between its real scalar extension and `⊕_(σ:F→R) V_σ`; its quadratic form is `Σ_σ Q_σ`. Assume F totally real and every `Q_σ` positive definite. The underlying module is finite free over Z of rank `[F:Q] rank_(O_F)L`, even when L is merely projective over `O_F`. Use a pseudo-basis (coefficient fractional ideals retained), the canonical number-field embedding lattice, and finite-index comparison to prove the diagonal image discrete and full. The associated metric is the bilinear form obtained by dividing the polar form by 2 over R. Its API consists of the trace evaluation, integral values, positivity, rank, full-lattice comparison, isometry transport, and compatibility with localization at each rational prime. The last decomposes `O_F⊗Z_p` over all primes of F above p; no single completion suffices.
(Source: restriction-of-scalars deduction using Mathlib `Algebra.trace`, `QuadraticMap.restrictScalars`, `LinearMap.compQuadraticMap`, `NumberField.mixedEmbedding`, and the ideal embedding lattice; the Z-lattice realization and finiteness results are IntegralLattices 0E and 2A–2G. Schulze-Pillot2021v2, Theorem 6.10, Remarks 6.11 and 6.13, pp.77–78, give the number-ring finiteness statement.)
**Checks.**

- For F=Q, this construction is the original integral quadratic form; rank zero remains rank zero and has determinant 1. For Q(x)=x², its values at 2, −3 and 0 are 4, 9 and 0; for 2x² its value at 3 is 18. These evaluate the trace carrier itself.
- For F=Q(√5), `O_F=Z[ω]`, ω=(1+√5)/2, and Q(x)=x², the trace form in basis (1,ω) is 2a²+2ab+3b², with rational Gram matrix [[2,1],[1,3]] of determinant 5. Its polar matrix has determinant 20; the factor of 2 in each dimension is retained.
- Taking just one embedding of Z[ω] into R gives a nondiscrete subgroup; both real embeddings are necessary. A nonprincipal coefficient ideal still has a Z-basis, and the comparison does not assert it has an `O_F`-basis.
- The zero form has zero trace form.

**Bounded integral endomorphisms.** Prove `finite_bounded_integral_endomorphisms`: on a finitely generated free Z-module with a positive integral trace form, for C≥0 there are finitely many integral linear endomorphisms T with `Q_Z(Tx)≤C²Q_Z(x)` for every x. Evaluate on a finite Z-basis and use IntegralLattices 2A for each image; an endomorphism is determined by these images. Prove `trace_scalar_operator_bound`: multiplication by `a∈O_F` is self-adjoint for the trace metric and satisfies this bound with `C=max_σ|σ(a)|`, using the real direct-sum comparison. This applies to a fixed finite set of integral algebra generators of `O_F`, whose bounds depend on F and the chosen generators, not on L.
(Source: deduction from the trace comparison and IntegralLattices 2A; Schulze-Pillot, Remarks 6.11 and 6.13, pp.77–78, for the intended number-ring scope.)
**Checks.**

- On Z with `Q_Z(x)=x²` and C=1, the allowed endomorphisms multiply by −1, 0 or 1.
- At C=0 only the zero map remains, including on the zero module.
- Without positivity, the zero quadratic form allows every integer multiplication and the finiteness assertion fails.

3.3.1. Prove that the integral isometry group of a totally positive number-field quadratic lattice is finite, by restriction through all real embeddings to a positive-definite real lattice.
Definiteness and full finite generation are essential; indefinite lattices can have infinite isometry groups.
(Source: trace-lattice deduction from IntegralLattices 2C; the stabilizer/mass convention is Voight2026, Definition 9.7.13.)
*Needs:* `numberRingTraceForm`, `traceLatticeRealComparison`, IntegralLattices 2C. Restriction of an `O_F`-isometry to its underlying Z-module is injective and preserves the trace form. Apply the existing positive Z-lattice automorphism finiteness theorem; do not plan it again.
**Checks.**

- For (Z,x²) the isometry group is {±1}, so its mass weight is 1/2.
- Positive definiteness cannot be dropped: Pell-type indefinite rank-two lattices have infinite stabilizers.

3.3.2. Prove that the integral-isometry class set of a fixed totally positive quadratic genus over a number ring is finite.
A fixed determinant/discriminant ideal and archimedean signatures belong to the genus data. This is finiteness of classes, not finiteness of all embedded lattices.
(Source: Schulze-Pillot, Theorem 6.10, Corollary 6.12 and Remarks 6.11, 6.13, printed pp.77–78; the following positive-definite proof uses IntegralLattices 2G through restriction of scalars.)
*Needs:* 2.4 `IntegralGenus.localIsometry`, `traceLatticeRealComparison`, `finite_bounded_integral_endomorphisms`, `trace_scalar_operator_bound`, IntegralLattices 2G. Local genus isometries make the positive integral trace lattices have the same rank and determinant, so 2G gives finitely many underlying Z-isometry classes. On each fixed representative, the images of finitely many algebra generators of `O_F` lie in the finite bounded-endomorphism sets just proved. There are therefore only finitely many possible `O_F`-actions. The trace pairing of F/Q is nondegenerate: the Z-polar form evaluated on (ax,y), for all `a∈O_F`, recovers the F-valued polar form, and hence Q since char F=0. Thus the trace form together with its `O_F`-action determines the original quadratic lattice up to `O_F`-isometry. This proves finiteness without imposing freeness over `O_F` or discarding coefficient ideals.
**Checks.**

- Infinitely many embedded coordinate changes can represent one integral-isometry class.
- The rank-one positive unimodular Z-genus has one class, though its isometry group has two elements.

Define `genusMass` (3.3.3): for a positive-definite genus with its proved finite class set, `mass(L)=Σ_[M] 1/|O(M)|` as a positive rational number. Proper mass uses proper classes and SO(M) separately; neither is substituted for the other without an index comparison.
Finite automorphism groups and a finite class set are supplied before summing. Their orders are positive because they contain the identity. The total Lean finite-sum adapter permits zero orders with inverse zero, but such inputs are outside arithmetic mass. Unweighted class number and mass are different invariants.
The basic theory includes finite sum of rational reciprocal integral-isometry stabilizer orders; the summand is independent of the chosen representative; a singleton class set has mass the reciprocal stabilizer order; a nonempty finite positive genus has strictly positive mass.
(Source: Voight2026, §9.7 genus class set.)
This variant is over a number ring; its index comparison is a separate target.
*Needs:* 3.3.1, 3.3.2.
**Checks.**

- The rank-one positive unimodular genus has ordinary mass 1/2, not class number 1.
- For proper rank-one classes the stabilizer is trivial and proper mass is 1.
- Changing representatives cannot change the stabilizer cardinality. Swapping two classes with stabilizer orders 2 and 4 preserves mass 3/4 and reverses their individual weights.
- Two classes with stabilizers of order two give mass `1`; the empty class set gives `0` in the total adapter, outside the nonempty-genus hypothesis of the positivity statement in the basic theory above.

3.3.4. Let q be totally positive over a totally real number field, G=SO(q), and `K_f` the integral stabilizer of a fixed lattice in its finite adelic genus. For compatible product Haar measures with convergent product `vol(K_f)`, proper mass equals `vol(G(K)\G(A))/(vol(G(K∞))·vol(K_f))`. Every double-coset contribution is the reciprocal order of the proper integral stabilizer.
Use proper SO classes and weights consistently. Local measures, archimedean measure and the convergent product are fixed before numerical evaluation. The numerator is not replaced by 2 until a separate Tamagawa-number theorem is supplied; low-rank tori have separate behavior.
(Source: double-coset integration in Gan–Hanke–Yu §7, printed pp.118–119; Benoist physical pp.5–7 supplies the quotient/Haar convention.)
*Needs:* 3.3.3 `genusMass`, AdelicAlgebraicGroups AA.2, AdelicAlgebraicGroups AA.3.
**Checks.**

- Rescaling one local Haar measure changes the numerator and local factor compatibly.
- For proper rank-one classes the SO stabilizer is trivial and mass equals class count. A proper class whose stabilizer has order four contributes 1/4; for example `SO(Z^2,x^2+y^2)` has order four.
- The numerical constant 2 is not an assumption-free formula for SO of rank 1 or 2.

**Rank-one Weil operators and quadratic fibres.** For a nondegenerate quadratic form Q on an m-dimensional K-space V, the adelic Schwartz–Bruhat space `S(V_𝔸)`, the character ψ of `A_K/K`, the self-dual measures and the Fourier transform for Q's polar pairing are those of AnalyticNumberTheoryPartII §§5.3g–5.3h, stated there for every nontrivial character of `A_K/K` and every nondegenerate pairing. On `S(V_𝔸)` define multiplication by ψ(bQ(x)) and normalized dilation `|a|^(m/2)φ(ax)`. Construct `quadraticWeilOperators Q` as the central extension of `SL₂(A_K)` generated by these operators, the Fourier transform and scalars, rather than declaring a linear SL₂ representation at each place. Prove the Gaussian relations and the splitting over SL₂(K); the global splitting follows from Poisson summation over `V(K)` (AnalyticNumberTheoryPartII §5.3h), or equivalently the product formula for the local Gaussian indices. Orthogonal changes of variables commute with these operators. Its API is preservation and continuity on `S(V_𝔸)`, the generator relations, rational splitting, orthogonal commutation, and invariance of the theta distribution `Θ(φ)=Σ_(x∈V(K))φ(x)`.
(Source: Weil, *Sur certains groupes d'opérateurs unitaires*, §13, p.160, and Theorem 2 with Corollaries 1–2, §14, pp.161–162, §40, formula (38), pp.191–193, Theorem 6 and proof, §41, pp.193–194, and Proposition 9 with its adelic corollary, §51, p.210. Only this quadratic rank-one subset is required here.)
**Checks.**

- Multiplication at b=0 and dilation at a=1 are the identity; dilation at −1 reflects the argument. Normalization uses the square root of the additive modulus.
- Theta invariance for a∈K× uses the bijection x↦ax and the product formula. Arbitrary adelic a need not preserve V(K), so invariance under all dilations is excluded.
- The Fourier element squares to the dilation at a=−1, not to the identity, because the polar pairing is symmetric (`τ = 1`). Over ℝ with `Q = x²/2`, whose polar pairing is `xy`, and `ψ_ℝ(x) = e^(2πix)`, Lebesgue measure is self-dual and `e^(−πx²)` is fixed, while `φ(x) = e^(−π(x−1)²)` has transform `y ↦ e^(2πiy) e^(−πy²)` and double transform `x ↦ e^(−π(x+1)²)`, so `F²φ(1) = e^(−4π)` against `φ(1) = 1`. A model in which the Fourier element is an involution is excluded: the Hartley transform `Hf(y) = ∫ f(x)(cos 2πxy + sin 2πxy) dx`, which is `H = ((1−i)F + (1+i)F⁻¹)/2`, squares to the identity on `S(ℝ)`, so `H²φ(1) = 1` instead of `e^(−4π)`. The cosine transform `C = (F + F⁻¹)/2` is no model either: `C² = (1 + F²)/2` is the projection onto even functions, and `C²φ(1) = (1 + e^(−4π))/2`.

For m>4 construct `quadraticFiberDistribution Q t` on {x≠0 : Q(x)=t}, with gauge dx/dQ. Prove `quadraticFiberFourier`: `φ↦F_φ(t)`, the integral against this gauge, is continuous in t and its Fourier transform is b↦∫φ(x)ψ(bQ(x))dx. This includes t=0 on the nonsingular locus. Apply Fourier inversion to the pushforward under Q; integrability of the oscillatory integral follows after diagonalization from the product of one-dimensional Gaussian estimates. Its decay exponent m/2 exceeds two, giving the continuity and summability needed here. No atomic mass at the singular point is included. Prove scaling `F_(φ∘a)(t)=|a|^(−m+2)F_φ(a²t)`, with compatible coordinate measures. The API includes positivity, orthogonal invariance, transport under isometry, scaling and the local-to-adelic product of these fibre measures. At almost all finite places, finite orthogonal orbit counts give the convergence factors; their deviation from one is `O(q^(−2))` in this rank range.
(Source: Weil, *Sur la formule de Siegel dans la théorie des groupes classiques*, Proposition 6, §37, p.54; §§42–43, pp.60–62; Theorem 2, §44, pp.62–63. The local pushforward/Fourier criterion is Proposition 1, §2, pp.6–7; its regularization lemmas are §1–2, pp.4–5.)
**Checks.**

- On a positive real form the fibre at a negative t is empty. At t=0 its nonsingular locus is empty, so its fibre distribution is zero, although δ₀ is nonzero.
- For the split form xy+z₁²+z₂²+z₃², the nonzero zero fibre is nonempty and has positive mass against a nonnegative test function supported near a nonsingular isotropic point.
- Scaling five coordinates by a gives `|a|^(−3)`, not `|a|^(−5)`; the quadratic target contributes the factor |a|². The hypothesis m>4 excludes the borderline convergence argument in rank four.

**Orthogonal theta average and Tamagawa number.** Prove `rankOneSiegelWeil`: for m>4, the integral of Θ(gφ) over `SO(Q)(K)\SO(Q)(A_K)`, with quotient measure normalized to one, equals the rank-one Eisenstein distribution. Construct that distribution from the rational Weil operators, with its zero term δ₀ and its full-rank terms `Σ_(t∈K) quadraticFiberDistribution(Q,t)`. Prove absolute convergence and continuity in φ before integrating. In rank one the parabolic exponent is m/4>1; reduction and the lattice height count bound the rational projective-line sum. The theta integral converges by reduction with exponent m−WittIndex(Q)>2. The uniqueness argument isolates a fibre by Fourier coefficients of the quadratic-phase operators, then uses orthogonal transitivity at one good finite place to make its difference a scalar multiple of the canonical fibre measure. Dilation towards zero has exponent −m/2+2<0, whereas the difference remains bounded on the reduced adelic domain; hence that scalar is zero. The zero coefficient agrees because the averaging measure has total mass one. This proves the comparison without assuming a Tamagawa number.
(Source: Weil 1965, Theorems 1–3, §§40–44, pp.57–63; Theorem 4, §50, pp.72–74; Proposition 8, §51, pp.75–76; Theorem 5 and proof, §52, pp.76–80.)

Prove `orthogonalTamagawa_stabilizer`: for a nonzero vector in rank m>4, the group and its connected stabilizer have equal Tamagawa numbers with compatible invariant gauges. Unfold its rational orbit in the theta identity and compare the quotient gauge with dx/dQ. A nonisotropic stabilizer is SO of its orthogonal complement; an isotropic stabilizer is SO of the rank m−2 residual form extended by a unipotent group of Tamagawa number one. These assertions include the same convergence factors on both group measures.
(Source: Weil 1965, §§53–54, pp.80–82, especially formula (43).)

Prove `quaternionAdjointTamagawa`: τ(PGL₁(D))=2 for a quaternion algebra over a number field. First the zeta-residue calculation with Poisson summation on `D_𝔸` (AnalyticNumberTheoryPartII §5.3h) gives τ(SL₁(D))=1 and normalized τ(GL₁(D))=1; the reduced norm has image the idèles positive at ramified real places, and weak approximation identifies the resulting quotient with the ordinary idèle-class quotient. The global norm image is proved by choosing a quadratic polynomial of prescribed norm irreducible at every ramified place and using the quadratic embedding criterion. For `1→G_m→GL₁(D)→PGL₁(D)→1`, Hilbert 90 gives trivial local and global lifting obstructions. The quotient-volume formula has character index two because Nrd restricted to the scalar `G_m` is t². Its Jacobian therefore gives `τ(PGL₁(D))=2τ(GL₁(D))/τ(G_m)=2`. Construct this character-index comparison from Smith normal form, compatible local gauges, the character L-factors and quotient integration; do not infer it from a finite kernel's cardinality.
(Source: Voight, Theorems 29.10.1 and 29.10.20, pp.516–521, and Theorem 29.11.3 and proof, pp.524–525; Main Theorem 14.7.4 and proof, pp.225–227; Sansuc, *Groupe de Brauer et arithmétique des groupes algébriques linéaires sur un corps de nombres*, Proposition 10.4 and proof, pp.74–77, and Corollary 10.5, p.77. The idèle residue is the library's `NumberField.dedekindZeta_residue`; ClassFieldTheory supplies Hilbert 90 and the idèle-class quotient.)

Prove `orthogonalTamagawa_two`: τ(SO(Q))=2 for every nondegenerate quadratic form of rank m≥3 over a number field. Rank three is PGL₁ of the even Clifford quaternion algebra (QuadraticFormInvariants Layer 2). For rank four diagonal Q=Q₃⊕⟨a⟩, apply the rank-five stabilizer comparisons to Q⊕⟨−a⟩≅Q₃⊕H: its nonisotropic stabilizer has form Q and its isotropic stabilizer has residual form Q₃. This identifies both constants with the rank-three value. Higher ranks descend by nonisotropic vectors. The intermediate form may be indefinite; its finite adelic volume comes from AdelicAlgebraicGroups AA.3, not positive definiteness.
*Needs:* AdelicAlgebraicGroups AA.1–AA.3, 3.3 rank-one Weil operators and fibre measures, quadratic local orbit/isometry theory and Clifford identification from QuadraticFormInvariants Layers 1–2 and 5–6, the quaternion norm comparison just stated, and 1.1 lattice/height bounds.
**Checks.**

- SO₁ is trivial and has Tamagawa number one, so m≥3 is essential; the binary torus also has a different theorem.
- Rank-three anisotropic and split forms give the same constant two. Compactness at the real places does not set the adelic quotient volume to one.
- For Q₄=⟨1,1,1,1⟩ over Q, the auxiliary Q₅=⟨1,1,1,1,−1⟩ has the nonzero isotropic vector (0,0,0,1,1); both reductions give the required comparison. The rank-four form itself has no such rational isotropic vector.

**Positive- and negative-integer zeta values in the mass formula.** Prove `completedDedekindZeta_eq_factor_mul`: for a number field K, write `Λ_K` for LFunctions' `completedDedekindZeta K` and `ζ_K^c` for its continuation `dedekindZetaC K`, and let `F_K(s) = |d_K|^(s/2) · (dedekindZetaData K).gammaFactor s`, the conductor/Gamma multiplier of `HasDirichletAgreement.completes` for the Dedekind card. Then the meromorphic germs of `Λ_K` and of `F_K · ζ_K^c` agree at every point of ℂ, and their values agree at every point where both are analytic. On `Re s > 1` this is `completedDedekindZeta_eq` together with `dedekindZetaC_eq`; LFunctions' `eventuallyEq_of_meromorphic_of_eqOn_halfPlane` propagates the identity to germs everywhere, and at a point where both sides are analytic equal punctured germs give equal values by continuity. For totally real K the value identity holds at every negative odd integer, where `Γ_ℝ` has no pole; at the poles of the Gamma factors only the germs are compared. Apply `Λ_K(1−s) = Λ_K(s)` (`completedDedekindZeta_one_sub`, off 0 and 1) with Mathlib's Gamma recurrence and reflection formulas to convert `ζ_K(1−2i)` into a nonzero real multiple of `ζ_K(2i)`, i ≥ 1. In the even-rank case with E=K(√disc Q) a field, Gan–Hanke–Yu's `L(1−r, χ)` is the value at `1−r` of the continued Hecke L-function of the quadratic character `η_{E/K}` (LFunctions Layer 5); AnalyticNumberTheoryPartI §2.7 gives `ζ_E(s) = ζ_K(s) · L(s, η_{E/K})` on `Re s > 1`, and `eventuallyEq_of_meromorphic_of_eqOn_halfPlane` makes it an identity of germs everywhere, so `L(s, η_{E/K})` is the germ quotient `ζ_E^c/ζ_K^c`; for odd r, where disc Q is totally negative and E is a CM field, numerator and denominator both vanish to order d at `1−r`, and only the germs are compared. The relative factor is `Λ_E/Λ_K`, with discriminant power from `disc(E) = disc(K)² N(d_E/K)`, and the two Dedekind functional equations take `L(1−r, η_{E/K})` to `ζ_E(r)/ζ_K(r)`. These conversions carry Gan–Hanke–Yu's negative-integer form of the mass, Propositions 7.4–7.5, to the positive-integer form of 3.3.5. No continuation or functional equation is constructed here; the library's total L-series is not the continuation at negative integers.
(Source: LFunctions Layer 3, the Dedekind functional equation `completedDedekindZeta_one_sub` for `K` and `E`, and Layer 5, the continued finite-order Hecke L-functions; AnalyticNumberTheoryPartI §2.7, *Quadratic zeta factorization and the residue quotient*, for `ζ_E = ζ_K · L(s, η_{E/K})`; Neukirch VII (8.5)–(8.6), pp.502–503; Gan–Hanke–Yu, (7.2) and Propositions 7.4–7.5, pp.119–120.)
*Needs:* LFunctions Layer 3 `dedekindZetaC`, `dedekindZetaC_eq`, `completedDedekindZeta`, `completedDedekindZeta_eq`, `completedDedekindZeta_one_sub`, `eventuallyEq_of_meromorphic_of_eqOn_halfPlane`; LFunctions Layer 0 `AnalyticLFunctionData.gammaFactor` and Layer 3 `dedekindZetaData`; LFunctions Layer 5 (the continued finite-order Hecke L-function of `η_{E/K}`); AnalyticNumberTheoryPartI §2.7; Mathlib `Complex.Gamma_add_one`, `Complex.Gamma_mul_Gamma_one_sub`.
**Checks.**

- For K = ℚ, `F_ℚ(s) = Γ_ℝ(s)`, so `F_ℚ` takes the values 1, 1/π, 1/(2π) at s = 1, 2, 3, and the discriminant multiplier is one.
- For a field with one complex place and no real place, `(dedekindZetaData K).gammaFactor 1 = Γ_ℂ(1) = 1/π`; omitting the factor two in Mathlib's `Gammaℂ` gives 1/(2π) and the wrong mass normalization.
- `ζ_ℚ^c(−1) = −1/12` and `ζ_ℚ(2) = π²/6`, and the conversion gives `ζ_ℚ(−1) = −ζ_ℚ(2)/(2π²)`; the mass uses the absolute value of the negative-integer product. The total L-series at −1 is not −1/12.

Define `orthogonalArchimedeanConstant r oddRank` by the factorial products in 3.3.5. Prove positivity and `γ_odd(r+1)/γ_odd(r)=(2r+1)!/(2π)^(2r+2)`. Use `orthogonalSkewBasisVolume n` as the consumer spelling of IntegralLattices §7E's product `∏_(j=2)^n 2π^(j/2)/Γ(j/2)`, with empty product one, and define `orthogonalMassGaugeScale n` as `2^(−floor(n/2))` for odd n and one for even n. Import the sphere-factor recurrence as `orthogonalSkewBasisVolume_step` and positivity; prove the factorial comparisons `orthogonalSkewBasisVolume_odd`, `V_(2r+1)=2^r/γ_odd(r)`, and `orthogonalSkewBasisVolume_even`, `V_(2r)=1/γ_even(r)`, r≥1 in the even formula.

Use `compactOrthogonalSkewBasisVolume` as the alias/comparison with IntegralLattices §7E's Euclidean volume theorem: the metric makes `E_ij−E_ji`, i<j, orthonormal and SO(n) has total volume `V_n`. The supplier provides the Riemannian sphere submersion, its density factorization, sphere volume and product, with SO(1) a point. Define the real mass gauge as `orthogonalMassGaugeScale n` times this measure. Prove `compactOrthogonalGaugeVolume`, giving 1/γ in odd and even rank. For a positive real form, transport this gauge by an isometry to the standard form; conjugation by any orthogonal isometry preserves it.

Prove `orthogonalPinnedGaugeJacobian`: for `Q=Σ_(i=1)^r u_i v_i+w²` in odd rank, and `Σ_i u_i v_i` in even rank, take a primitive cocharacter basis of the split SO torus and the pinned root generators. The reciprocal determinant top differential in this basis, transported by `u_i=(e_(2i−1)+ie_(2i))/2` and `v_i=(e_(2i−1)−ie_(2i))/2`, has real absolute density `2^(−r)` in odd rank and one in even rank relative to the skew-orthonormal metric. Each toral direction contributes absolute determinant one, each pair of short-root generators contributes two, and the four long-root directions for each i<j contribute one. There are r short pairs only in odd rank. This proves that the pinned real density has compact volume 1/γ. It is invariant under changing the ordering or signs of the pinning. This is a matrix calculation from ReductiveGroups Layer 9's root maps and cocharacter lattice; the metric and density carriers are DifferentialGeometry 12.1 and 12.4.

Prove `orthogonalIntegralRealGaugeCompatibility`: compare this pinned real density and the local good-special-model gauges in the globally normalized Tamagawa product, including the motive, discriminant and ramification factors. The real Jacobian does not by itself identify that global product; the proof uses the canonical-measure/conductor comparison of Gross–Gan, Proposition 10.7, as in GHY §2, which is part of this target and is not supplied by the sphere calculation. (GHY §2, pp.102–105, and Proposition 7.4, p.119; Kirschmer2013 §3, pp.3–4.)
*Needs:* IntegralLattices §7E for the Euclidean sphere fibration and volume; ReductiveGroups §§9B and 9B.6 for the pinning (root maps, cocharacter lattice and the pinned split `SO`); DifferentialGeometry 12.1 and 12.4 for metrics and densities; the canonical local gauges of §3.3.
**Checks.**

- `γ_odd(0)=V_1=1`; this empty product supplies no rank-zero Tamagawa formula.
- `V_2=2π`, `V_3=8π²`, `V_4=16π⁴`. The mass-gauge scale at n=1,3,4,5 is 1, 1/2, 1, 1/4; its rank-three volume is 4π². Calling the unscaled skew-basis volume 4π² would be false.
- In rank three the ordered columns `(H,e_short,f_short)`, in skew coordinates, form [[−i,0,0],[0,−1,−1],[0,−i,i]] with determinant −2. Replacing H by the coroot 2H gives −4 and the wrong gauge. The four long-root columns have determinant −1. These pin the odd-rank scaling, toral lattice and long-root normalization.
- `γ_odd(1)=1/(4π²)`, `γ_odd(2)=6/(2π)⁶`, `γ_even(2)=1/(2π)⁴`. Substituting the odd formula at even rank changes the answer.

3.3.5. Let K be a totally real number field of degree d≥1, K=ℚ included, Q a totally positive nondegenerate m-dimensional form, m≥3, and Λ the genus of maximal integral `O_K`-lattices. With ordinary O-isometry mass, r=floor(m/2), G=SO(Q), `2 mass(Λ)=2 γ_G^d |disc K|^(dim G/2) L(G) ∏_p λ_p(Q)`. Here `dim G=r(2r−(−1)^m)`; `γ_G=∏_(i=1)^r(2i−1)!/(2π)^(r(r+1))` for odd m and `(r−1)!∏_(i=1)^(r−1)(2i−1)!/(2π)^(r²)` for even m. `L(G)=∏_(i=1)^r ζ_K(2i)` for odd m; `ζ_K(r)∏_(i=1)^(r−1)ζ_K(2i)` for even m with square discriminant; otherwise `[ζ_E(r)/ζ_K(r)] N(d_E/K)^(r−1/2)∏_(i=1)^(r−1)ζ_K(2i)`, E=K(√disc Q). Here `ζ_K` is Mathlib's `NumberField.dedekindZeta K`; since m≥3, every argument is an integer at least 2 (even m forces r≥2), where the Dirichlet series and its Euler product converge, so no continuation enters the statement. The local `λ_p` are `maximalLocalMassFactor` below; they are distinct from the hermitian normalized density polynomial of 3.2.
Maximal integrality is essential. Do not apply this formula to arbitrary lattices or indefinite forms. The leading two multiplies the ordinary O mass; τ(SO)=2, the compatible Tamagawa measures, and the evaluation of the archimedean volume require separate proofs. The preceding targets supply the orthogonal Tamagawa number and completed-zeta conversion; `orthogonalIntegralRealGaugeCompatibility` supplies the comparison of the integral and real gauges. By 2.4.6 the ordinary genus Λ is a single proper genus, so the `SO` quotient of 3.3.4 computes its proper mass, which 3.3.6 identifies with `2 mass(Λ)`; this is the left side of the formula. The finite exceptional product and convergent positive-integer zeta Euler products are required.
(Source: Kirschmer2013, pp.3–4, Definition 3.1, Proposition 3.2 and Theorem 3.3, for the positive-integer form; Kirschmer's standing hypothesis that the base field has degree at least two, §2, p.2, belongs to his enumeration and is not used by the formula. Gan–Hanke–Yu, *On an exact mass formula of Shimura*, §6 Tables 3–4, printed pp.115–116, §7, p.118, which takes the base field to be an arbitrary totally real number field, and Propositions 7.4–7.5, pp.119–120, cover every degree, including K=ℚ.)
*Needs:* 3.3 `genusMass`, 3.3.4, 3.3.6, 2.4 `IntegralGenus.localIsometry`, 2.4.6.
**Checks.**

- Class number one implies mass=1/|Aut L|; it is not an unweighted class count.
- The formula is restricted to m≥3; binary zeta-at-one substitution is excluded.
- A dyadic exceptional factor is retained rather than set to one.
- For K=ℚ, d=1, and Q=x²+y²+z², the lattice ℤ³ is maximal: on an integral overlattice the polar pairing with eᵢ, which is 2xᵢ, is integral, so the overlattice lies in (½ℤ)³, and a vector with entries in {0,1/2}, not all zero, has value 1/4, 1/2 or 3/4. Here m=3, r=1, dim G=3 and `d_Q=−1`; at p=2 the Witt sign is `(−1,−1)₂=−1` with even valuation, type `I`, λ₂=(4−1)/(2·3)=1/2, and every odd prime has type `zero`. The right side is 2·(1/(4π²))·ζ(2)·(1/2)=1/24, and the left side is 2·(1/48)=1/24, since the genus has one class and |O(ℤ³)|=48. Imposing d≥2 would exclude this instance, which the formula satisfies.

3.3.6. Prove that in positive rank, for the genus of a totally positive lattice over a number ring, the sum of the proper masses of the proper genera inside its ordinary genus is twice its ordinary mass. The rational group `O(Q)(K)` has two determinant components (a reflection supplies determinant −1). When an ordinary class has an improper integral automorphism it gives one proper class with an index-two proper stabilizer; otherwise it gives two proper classes with unchanged stabilizer. Both cases double its total weight. This comparison concerns the entire ordinary genus and does not assume it is a single proper genus; that identification is 2.4.6.
(Source: orbit–stabilizer deduction from the `O`/`SO` class sets of Kirschmer §2, p.3, and Gan–Hanke–Yu §7, pp.118–119.) *Needs:* 3.3.1–3.3.3, field reflection generation of QuadraticFormInvariants Layer 1.
**Checks.**

- The positive rank-one ordinary class has stabilizer order 2 and mass 1/2; its proper mass is 1.
- If an ordinary stabilizer has order 4 and has no improper automorphism, its two proper classes contribute 1/4+1/4=1/2.
- In rank zero `O=SO` is trivial, so both masses are 1 and the doubling formula is excluded.

Define `MaximalMassLocalType` (3.3.7) with cases `zero`, `I`, `IIPlus`, `IIMinus`, `II`, `IIIPlus`, `IIIMinus`. For a characteristic-zero nonarchimedean local field, rank `m≥3`, and diagonal form with coefficients `a_i`, use the **signed** discriminant `d_Q=(−1)^{m(m−1)/2}∏a_i` and Hasse invariant `c=∏_{i<j}(a_i,a_j)`. Its Witt sign is `ω=c` for `m≡1,2 (mod 8)`, `c(−1,−1)` for `m≡5,6`, `c(−1,d_Q)` for `m≡0,3`, and `c(−1,−d_Q)` for `m≡4,7`. For odd rank the nonzero types are `I` when `v(d_Q)` is even and `ω=−1`, and `IIPlus` or `IIMinus` when `v(d_Q)` is odd, according to `ω`. For even rank they are `I` when `d_Q` is square and `ω=−1`; `II` when the nonsquare discriminant extension is unramified and `ω=−1`; and `IIIPlus` or `IIIMinus` when that extension is ramified, according to `ω`. All other cases have type `zero`. This classification includes dyadic fields; it does not extend the characteristic-zero table to equal characteristic two.
`MaximalMassLocalType` names the table cases; `maximalMassWittSign` implements the rank-mod-eight conversion; `maximalMassLocalType` selects a case from rank, valuation parity, square class, ramification and Witt sign, and `maximalMassLocalType_basisChange` proves that a basis change preserves it.
(Source: Kirschmer §2, equation (1) and Table 1, pp.2–3; Gan–Hanke–Yu §6, pp.114–116.) *Needs:* 2.1 field invariants, local Hilbert symbols and quadratic-extension ramification from QuadraticFormInvariants Layers 5–6.
**Checks.**

- `⟨1,1⟩` has determinant 1 but signed discriminant −1; the split plane `⟨1,−1⟩` has signed discriminant 1.
- At odd rank and odd discriminant valuation the signs +1 and −1 select different `II` cases; at even valuation the positive sign has type `zero`.
- At even rank a ramified nonsquare discriminant has a `III` type for either sign, including residue characteristic 2; its local factor is not 1.
- `maximalMassWittSign` at rank `5` multiplies `c` by `(−1,−1)`, at rank `2` returns `c`, and at rank `3` multiplies by `(−1,d_Q)`. The selector `maximalMassLocalType` sends odd rank with odd valuation to `IIPlus` or `IIMinus` according to the Witt sign, odd rank with even valuation and positive sign to `zero`, and even rank with ramified nonsquare discriminant and negative sign to `IIIMinus`.

Define `orthogonalLocalVolumeRatio q NH NG orderH orderG` as `(q^(−NH)orderH)/(q^(−NG)orderG)` in Q. The normalized reductive quotient orders above give λ, and the canonical local stabilizer volume is its reciprocal. Its API is positivity and the self-ratio identity with q>1 and both orders positive; it also respects an isomorphism of either finite reductive quotient. The total arithmetic expression returns zero at orderG=0, outside the group hypotheses. A zero quotient order is never used in a volume theorem. (Source: Gan–Hanke–Yu, §2, equations (2.6)–(2.13), pp.104–105.)

**Checks.**

- The good split rank-three quotient at q=3 has N=1 and order 24 on both sides; the ratio is one.
- For `Q=x²+y²+3z²` over ℚ₃ the maximal integral lattice is ℤ₃³. The unramified norm x²+y² has even valuation when nonzero, whereas 3z² has odd valuation; they cannot cancel, so Q is anisotropic and an integral value forces integral coordinates. The full reductive quotient is `O₂⁻(𝔽₃)`, of order 8, with NG=0. Against NH=1 and orderH=24, λ=(24/3)/8=1 and the canonical stabilizer volume is 1. The determinant-one isometry `diag(1,−1,−1)` realizes the component omitted by `SO₂⁻`; retaining only its order 4 would incorrectly give λ=2. (Gan–Hanke–Yu, Table 4, p.116, both anisotropic ternary branches.)
- The corresponding numerical q=2 ratio with orders 6 and 3 is one. This checks the arithmetic expression; it does not assign an arbitrary dyadic lattice this quotient type.
- A zero denominator order gives zero in the total definition, where division by zero is zero, and fails the positive-order volume hypotheses. Omitting that guard would produce a false positivity theorem.
- At `q = 2` with `N_H = N_G = 1`, orders `6, 6` give ratio `1` and orders `6, 12` give `1/2`; with `N_G = 0` and orders `6, 6` the ratio is `1/2` and the stabilizer volume is its reciprocal `2`.

**Smooth maximal orthogonal stabilizers.** For a characteristic-zero complete discretely valued field F with finite residue field k of cardinality q≥2, a nondegenerate quadratic space (V,Q) of rank m≥3, and a maximal integral lattice Λ, construct `smoothMaximalOrthogonalModel`. Its generic fibre is SO(Q); its integral points are exactly the SO(F)-stabilizer of Λ. Construct its special fibre, unipotent radical, and maximal reductive quotient `maximalOrthogonalReductiveQuotient`, retaining the component group. Prove that the standard-representation closure in GL(Λ) gives this smooth model except when the residue characteristic is 2, m is even, and the discriminant extension is ramified. In that case the special fibre has two components, and its identity component is the closure in GL(A²⊕Λ) of the enlarged representation below. These are affine group schemes with their actual coordinate Hopf algebras, not just groups of A-points. Construct their morphisms under unramified scalar extension and the identification of the generic fibre. Smoothness, integral points, reduction surjectivity, component group, and the reductive-quotient table are separate API targets `smoothMaximalOrthogonalModel_smooth`, `_integralPoints`, `_reduction_surjective`, `_components`, and `maximalOrthogonalReductiveQuotient_type`.
(Source: Gan–Hanke–Yu, Proposition 6.12 and Remarks, p.116; Proposition 6.15, pp.117–118; Tables 3–4, pp.115–116. Use ReductiveGroupsPartII RG2.3.1 and RG2.3.3 for the general smooth affine/parahoric model, special-fibre quotient and schematic closure. The specialization is the lattice-specific closure argument of Gan–Hanke–Yu; Bruhat–Tits II 4.6.2 and 4.6.7, pp.124–127, identify the model, integral points and reduction.)
**Checks.**

- In odd rank 3, split good reduction has reductive quotient SO₃; at q=2 its group of rational points has order 6, and the good factor is 1.
- In even rank 4, ramified discriminant at a dyadic place gives a two-component quotient of type (Z/2)×SO₃; discarding the components doubles its factor from 1/2 to 1.
- The naive determinant-one quadratic-preserving equations and the smooth model have the same integral points but need not have the same points modulo π; counting their first residue fibres is not interchangeable.

**Enlarged dyadic representation and congruence subgroups.** In the exceptional case write `V=H^(r−1)⊕E` and `Λ=H_A^(r−1)⊕A_E`, with E/F ramified quadratic. Let d be the different exponent. Choose h≥h′ with h+h′=d and h−h′ either 0 or 1, and a basis `(e_r,f_r)` with polar-dual lattice `Λ̃=H_A^(r−1)⊕Aπ^(−h)e_r⊕Aπ^(−h′)f_r`. For the block matrix M(g) on V and `N=diag(π^(−h),π^(−h′))`, define `dyadicEnlargedRepresentation` by the three-block matrix [[I₂,0,0],[M₁₂N,M₁₁,M₁₂],[(M₂₂−I₂)N,M₂₁,M₂₂]]. Prove it is a faithful rational representation, identify its smooth identity-component closure, and prove `smoothOrthogonalCongruenceKernel`: for every integer a>0 the reduction kernel is `{g:(g−1)Λ̃⊆π^aΛ}` in the exceptional case and `{g:(g−1)Λ⊆π^aΛ}` otherwise. These formulas use the quadratic polar pairing defining Λ̃, without replacing it by a half pairing over A. The API evaluates identity and multiplication, changes the chosen adapted basis by integral conjugation, and compares the two congruence conditions when Λ̃=Λ.
(Source: Gan–Hanke–Yu equations (6.13)–(6.16), pp.117–118, and Proposition 6.17 with proof, p.118.)
**Checks.**

- At g=1 every off-diagonal block is zero and the enlarged matrix is the identity of dimension m+2.
- For different exponent d=3, the two exponents are h=2,h′=1. At π=2 the diagonal entries of N are 1/4 and 1/2, so using equal exponents gives the wrong representation.
- On A=Z₂, Λ=A, Λ̃=(1/2)A, the endomorphism g−1=2 maps Λ into 2Λ but does not map Λ̃ into 2Λ. The two congruence conditions differ even at a=1; this calculation tests the conditions, without claiming g is an orthogonal automorphism of a rank-one lattice.

**Reductive-quotient orders and canonical local volume.** Prove `finiteOrthogonalOrder`: for the nonsingular split and nonsplit quadratic groups over `F_q`, `|SO_(2r)^±(F_q)|=q^(r(r−1))(q^r∓1)∏_(i=1)^(r−1)(q^(2i)−1)`, r≥1. For odd dimension 2r+1, the reductive group of type `B_r` has order `q^(r²)∏_(i=1)^r(q^(2i)−1)`; in characteristic 2 use its reductive orthogonal realization, rather than imposing a nondegenerate alternating polar form in odd dimension. Retain the orders of the disconnected O-factors in Tables 3–4. Define `orthogonalLocalVolumeRatio` as `q^(−N(H⁰))|H⁰(k)|` divided by `q^(−N(Ḡ))|Ḡ(k)|`, where H⁰ is the good special quotient of the quasi-split inner form, Ḡ is the entire maximal-lattice reductive quotient, and N counts positive roots of the identity component. Its API proves positivity, good value 1, unramified-extension compatibility, and identification with `maximalLocalMassFactor`. Prove the measure comparison `orthogonalCanonicalLocalVolume`: let `ω_H` be a top differential nonzero modulo the uniformizer on the smooth good special model of the quasi-split inner form, and transport it to the canonical inner-form gauge `|ω_v|`. If `ν_v` is instead nonzero on the smooth Iwahori model, then `|ω_v|=q^(−N(H⁰))|ν_v|`. Define `μ_v=L_v(M_G^∨(1))|ω_v|`. For the maximal-lattice stabilizer `K_v`, prove `μ_v(K_v)=1/λ_v`. The local motive identity is `L_v(M_G^∨(1))^(−1)=q^(−dim H⁰)|H⁰(k)|`. Count Iwahori reduction, multiply by its index in `K_v` and by `q^(−N(H⁰))`; the unipotent dimensions cancel to leave this ratio. Identifying `ω_v` with `ν_v` would omit that last factor. No smoothness of the naive orthogonal equations is used. (GHY §2, equations (2.6)–(2.13), pp.104–105.)
(Source: Gan–Hanke–Yu §2, equations (2.7)–(2.12), pp.104–105, and Tables 3–4, pp.115–116; their proof derives the required local measure formula from the smooth parahoric model.)
**Checks.**

- At q=2, SO₄⁺ has order 36 and SO₄⁻ has order 60; swapping the discriminant signs changes the quotient count.
- The total even-order polynomial at r=0 returns 0 in its split branch and 2 in its nonsplit branch; these are outside its r≥1 group interpretation. SO₀ itself is trivial. At q=1 the odd rank-three polynomial returns zero, and q=1 is not a residue-field cardinality.
- At q=3, the two binary full orthogonal groups have orders 4 and 8; their special groups have orders 2 and 4. Retaining the full component group is necessary.
- At q=2,r=1, an odd nonsplit unit-discriminant case has λ=1/2 and `μ_v(K_v)=2`. The exceptional even ramified case has λ=1/2 as well; a local volume need not be bounded by 1.

3.3.8. Define the rational function `maximalLocalMassFactor(q,r,odd,t)` for residue cardinality `q≥2`, rank `2r+1≥3` when `odd`, and rank `2r≥4` otherwise. Type `zero` gives 1. For odd rank, type `I` gives `(q^{2r}−1)/(2(q+1))`, and type `IIPlus` or `IIMinus` gives `(q^r±1)/2`. For even rank, type `I` gives `(q^{r−1}−1)(q^r−1)/(2(q+1))`, type `II` gives `(q^{r−1}+1)(q^r+1)/(2(q+1))`, and either `III` type gives `1/2`. The function is used only with the compatible types of 3.3.7. The only denominators are 2 and `2(q+1)`, which are nonzero in ℚ.
`maximalLocalMassFactor` evaluates the rational table; `maximalLocalMassFactor_zero` is its good-place value; `maximalLocalMassFactor_odd_I`, `maximalLocalMassFactor_even_II`, and `maximalLocalMassFactor_even_III` pin the exceptional factors. The local comparison identifies these factors with the reductive-quotient factors of the smooth integral stabilizer model, including its component group. Use `smoothMaximalOrthogonalModel`, `maximalOrthogonalReductiveQuotient_type`, `finiteOrthogonalOrder` and `orthogonalCanonicalLocalVolume` to prove this comparison.
(Source: Kirschmer Definition 3.1, p.4; Gan–Hanke–Yu Tables 3–4, pp.115–116, Proposition 6.12 and its remarks, p.116.) *Needs:* 3.3.7, finite reductive-group orders and smooth integral stabilizer models.
**Checks.**

- At `q=2,r=1`, odd types `I`, `IIPlus`, `IIMinus` give respectively `1/2,3/2,1/2`.
- At `q=3,r=2`, even types `I`, `II`, `IIIPlus` give respectively `2,5,1/2`.
- Good type `zero` gives 1 at `q=2`; ramified even type `IIIMinus` gives `1/2`, so dyadic factors cannot all be dropped.

### 3.4 Theta series and their coefficients

**Theta series of a positive definite integral lattice** (3.4.1). For a positive definite `L : TauCeti.IntegralLattice V` (the Completed IntegralLattices carrier: a full ℤ-submodule of a rational space with a symmetric rational form `B` that is integral on `L`), its theta series is Tau Ceti's `ZLattice.thetaSeries (TauCeti.IntegralLattice.realModel L hL)`, which is `τ ↦ Σ_{x ∈ L} exp(π i τ B(x,x))` on the upper half-plane because `‖1 ⊗ x‖² = B(x,x)`. No second theta series is defined here. Writing `q = exp(π i τ)`, the coefficient of `q^m` is the representation number `r_L(m) = #{x ∈ L : B(x,x) = m}` (`TauCeti.IntegralLattice.representationNumber`): this is `TauCeti.IntegralLattice.qExpansion_two_thetaSeries_realModel_coeff`. For a lattice that is `TauCeti.IntegralLattice.IsEven`, the series is a power series in `exp(2π i τ)` with coefficient `r_L(2m) = #{x : B(x,x)/2 = m}` at `m`: this is `TauCeti.IntegralLattice.IsEven.qExpansion_thetaSeries_realModel_coeff`. Absolute summability and holomorphy on the upper half-plane are `ZLattice.summable_thetaSeries` and `ZLattice.mdifferentiable_thetaSeries`. In rank zero the sole vector is zero. Modularity of the series is not stated in this roadmap.
Positive definiteness is essential: for an indefinite or negative definite form the series diverges, and the real model is not defined. An odd lattice has half-norms in `½ℤ`, so the `exp(2π i τ)`-expansion convention applies only to even lattices.
Prove the two identities that the pin does not state on this carrier. First, `Θ_{L ⊥ M} = Θ_L · Θ_M` for Tau Ceti's `TauCeti.IntegralLattice.orthogonalSum`: a linear isometry carries the real model of `L ⊥ M` onto the orthogonal sum of the real models of `L` and `M`, where ThetaSeries 3D gives the product formula. Second, `Θ_{L(a)}(τ) = Θ_L(aτ)` for a positive integer `a` and Tau Ceti's rescaled lattice `TauCeti.IntegralLattice.scale a L`, whose form is `a·B`: both series are sums over the carrier of `L` along `TauCeti.IntegralLattice.realModelCarrierEquiv` with equal summands, and on the real side this is `ZLattice.thetaSeries_smul` with `c = √a`. The value at `τ = it` is the Gaussian sum `Σ_{x ∈ L} exp(−π t B(x,x))`.
(Source: Duke 1988, printed p.74; ThetaSeries Layers 2D, 2G and 3.)
*Needs:* Tau Ceti `TauCeti.IntegralLattice.realModel`, `TauCeti.IntegralLattice.realModelCarrierEquiv`, `ZLattice.thetaSeries`, `ZLattice.summable_thetaSeries`, `ZLattice.mdifferentiable_thetaSeries`, `ZLattice.thetaSeries_smul`, `TauCeti.IntegralLattice.qExpansion_two_thetaSeries_realModel_coeff`, `TauCeti.IntegralLattice.IsEven.qExpansion_thetaSeries_realModel_coeff`, `TauCeti.IntegralLattice.representationNumber` (IntegralLattices milestone 2B), `TauCeti.IntegralLattice.orthogonalSum` and `TauCeti.IntegralLattice.scale`; ThetaSeries 3D (orthogonal sums); Completed IntegralLattices Layer 1.
**Checks.**

- For `L = ℤ` with `B(x,y) = xy` the coefficient of `q` is `2`, of `q²` and `q³` is `0`, and of `q⁴` is `2`.
- For `L = ℤ²` with the standard form the coefficient of `q` is `4` and of `q²` is `4`.
- The rank-zero lattice has theta series `1`.
- For `L = ℤ` with `B(x,y) = xy`, the half-norm of `1` is `½` and its term has exponent `π i τ = 2π i τ · ½`. The two exponent formulas agree, but the series is not a power series in integral powers of `exp(2π i τ)`; the even convention does not apply.

### Examples

Over `𝔽_{q²}/𝔽_q` the embedding count of the zero rank-one source into an anisotropic rank-one target is `0`, while its representation count is `1`. For a rank-one hermitian lattice of valuation `a` the Siegel polynomial is `Σ_{i=0}^{a} (−X)^i`, and a self-dual lattice has polynomial `1`. The norm form `x² + y² = 3` over the unramified quadratic extension of `ℚ₃` has one solution modulo `3` and none modulo `9`: initial finite levels can be nonempty while the density is `0`. The square lattice `ℤ²` has four proper isometries, so its single proper class contributes `1/4` to the proper mass.

### Dependencies

Layer 2; Tau Ceti's real model and theta series, for 3.4; AnalyticNumberTheoryPartII §§5.3g–5.3h (adelic Schwartz–Bruhat functions, characters of `A_K/K`, self-dual measures, Fourier transform and Poisson summation), for 3.3; AdelicAlgebraicGroups AA.2 (quotient and Tamagawa measures) and AA.3 (reduction and finite volume); the existing ℤ-lattice supplier contracts in the boundaries section; Mathlib `ZMod`, `Nat.card`, the finite-quotient and Haar-measure API.

## Layer 4: Lattice points, star bodies and homogeneous dynamics

The branches of this layer are independent. Its lattice-point counts (4.1), Henk’s bound and Davenport’s estimate, are SieveMethodsAndPrimePatterns §0.11a. Homogeneous dynamics (4.2–4.3) states, with their exact hypotheses, Dani–Margulis nondivergence, Ratner’s orbit-closure, measure-classification and equidistribution theorems, and the two arithmetic applications: Margulis’s theorem on values of irrational indefinite forms and Duke’s equidistribution of lattice points on spheres; Howe–Moore decay of matrix coefficients and Moore ergodicity are ProbabilisticAndMetricNumberTheory §4.9a. Packing, covering and transference (4.4) go through the Gaussian-sum argument of Regev’s lecture, with the lattice Poisson summation it needs taken from ThetaSeries; star bodies, critical determinants and the existence of critical lattices are 4.5, with Mahler’s compactness criterion from ProbabilisticAndMetricNumberTheory §4.9b; Siegel’s mean value theorem is 4.6; the real-metric form of Construction A is 4.7.

### 4.1 Lattice-point counting

SieveMethodsAndPrimePatterns §0.11a owns Henk’s lattice-point bounds and Davenport’s estimate, for the bodies, lattices, zero-based minima `ZLattice.successiveMin` and counts of this roadmap, and they are cited from there. The ids of this subsection point to it: 4.1.1–4.1.3 are its index, sublattice and congruence-free counts; 4.1.4–4.1.5 its first-minimum bound; 4.1.6–4.1.11 its divisible rounding and the diagonal sublattice of its proof; 4.1.12 is `SieveLattice.lattice_count_lt_successive_minima`; and 4.1.13, with the bounded-format multiplicities, their counts and volumes and the uniform fibre bound, is `SieveLattice.davenport_multiset_estimate` with `SieveLattice.SemialgebraicMultiset`, `SieveLattice.multisetLatticeCount` and `SieveLattice.multisetVolume`.

### 4.2 Mixing, ergodicity and unipotent flows

**Scalar Lp pullback representations.** For a group G acting on a measurable space X and a measure μ, assume `hμ : ∀ g : G, MeasurePreserving (fun x => g • x) μ μ`. For `p : ℝ≥0∞` with `1≤p`, construct `scalarLpKoopman p μ hμ : ContRepresentation ℂ G (Lp ℂ p μ)` from Mathlib `Lp.compMeasurePreservingₗᵢ ℂ (fun x => g⁻¹ • x) (hμ g⁻¹)`. Prove `scalarLpKoopman_apply_ae`, namely `(π(g)f)(x)=f(g⁻¹ • x)` μ-almost everywhere, `scalarLpKoopman_norm`, `scalarLpKoopman_one`, `scalarLpKoopman_mul` with π(gh)f=π(g)(π(h)f), and `scalarLpKoopman_inv` with π(g⁻¹)(π(g)f)=f. Thus each operator is a surjective complex-linear isometry. These algebraic targets require neither a topology on G or X nor finite measure.

For a continuous action, assume G is a topological group, X is an R₁ space with its Borel σ-algebra, μ is inner regular on finite-measure sets by compact sets and locally finite, and p≠∞. Prove `scalarLpKoopman_strong`: g↦π(g)f is continuous for every f. Apply Mathlib `Lp.compMeasurePreserving_continuous` to the continuous family x↦g⁻¹ • x. In particular a measure-preserving continuous real flow φ gives, by G=`Multiplicative ℝ`, `U_t f=f∘φ_(−t)`, `U_0=id`, `U_(s+t)=U_s U_t` and `‖U_t f‖=‖f‖`, with strong continuity for finite p under these measure hypotheses. For p=2 and the invariant probability of a lattice quotient G/Γ this is the Koopman representation of ProbabilisticAndMetricNumberTheory §4.9a.
(Source: Morris2015v6, Example 11.1.3, printed p.214, for inverse-element pullback; the scalar Lp extension uses change of variables, recorded in Mathlib `Lp.coeFn_compMeasurePreserving`, `Lp.norm_compMeasurePreserving`, `Lp.compMeasurePreserving_id`, `Lp.compMeasurePreserving_comp` and `Lp.compMeasurePreservingₗᵢ`, `Mathlib/MeasureTheory/Function/LpSpace/Basic.lean`, and `Lp.compMeasurePreserving_continuous`, `Mathlib/MeasureTheory/Function/LpSpace/ContinuousCompMeasurePreserving.lean`.)
**Checks.**

- The identity element fixes every Lp class, and applying g followed by g⁻¹ returns the original class, including for the zero measure.
- On three points with counting measure, the cycle 0→1→2→0 sends the observable (0,1,2) to (2,0,1). Combining it with the transposition (0 1) tests π(gh)=π(g)π(h): forward-element pullback reverses this order.
- For translations `φ_t(x)=x+t` on R with Lebesgue measure, `U_t 1_[0,1]=1_[t,t+1]` and its Lp norm is one for every 1≤p≤∞. Infinite total measure does not obstruct the isometry or group law.
- For the same translations, `‖U_t 1_[0,1]−1_[0,1]‖_∞=1` for every t≠0. Strong continuity requires the finite-p hypothesis even for a continuous measure-preserving flow.
- The dilation x↦2x is continuous but does not preserve Lebesgue measure: its pullback of `1_[0,1]` has L² norm 1/√2. Continuity alone does not supply the isometry.

**Good functions and exterior covolumes.** On finite-dimensional real normed spaces with a locally finite additive Haar measure, define `GoodOn f C α V`, with C,α>0, to mean that f is continuous on V and, for every ball B with its closure contained in V and every δ>0, `vol{x∈B:|f(x)|<δ sup_B|f|}≤Cδ^α vol(B)`. When `sup_B|f|=0` this relative sublevel is empty. This is the division-free equivalent of the source's absolute-threshold bound with its zero-supremum convention. Its API is `GoodOn_abs`, `GoodOn_smul`, `GoodOn_max`, its finite-supremum iteration `GoodOn_sup` (requiring C,α>0 also for an empty family), and `polynomial_good`: a real polynomial of degree at most k≥1 is `(2k(k+1)^(1/k),1/k)`-good. The proof chooses k+1 separated sublevel points and uses Lagrange interpolation. Define `primitiveExteriorCovolume h Δ b` as the supremum over tuples I:Fin k→Fin d of `|det((hb_j)_(I_i))|`, for an integral basis b of rank k. Repeated rows contribute zero and the rank-zero value is one. This is the coordinate sup norm of the exterior product of an integral basis of hΔ, independent of its orientation; it is comparable, not identical, to Euclidean covolume. Its API is `primitiveExteriorCovolume_basisChange`, `primitiveExteriorCovolume_nonneg`, `primitiveExteriorCovolume_continuous`, positivity for invertible h and real-independent basis vectors, and `primitiveExteriorCovolume_rank_one`: in rank one it equals `‖hb_0‖_∞`. The saturated-extension estimate is the rank-increasing target below.
(Source: Kleinbock–Margulis §3, Lemma 3.1, Proposition 3.2, pp.6–7, and §5, Lemma 5.1, pp.13–14.)
**Checks.**

- The zero polynomial is good by the zero-supremum branch; a nonzero constant has empty sublevels below its absolute value.
- `max(|t|, 1)`, `max(0, |t|)` and the finite supremum of `|t|` and `1` are `(4,1)`-good on `ℝ`, and the maximum is symmetric in its two arguments.
- On (−1,1), f(t)=t has sublevel proportion ε for 0<ε≤1, whereas f(t)=t² has proportion √ε. A degree-independent exponent one would fail.
- For the primitive vector (1,1) exterior sup norm is 1 and Euclidean length is √2; sign reversal leaves the former unchanged. Rank-zero exterior product has norm 1, but is excluded from the nonzero-subgroup poset.
- A generator (2,0) gives exterior norm 2; diag(2,3) sends (1,1) to exterior norm 3; the zero matrix gives norm 0 in positive rank and fails invertibility.
- The rank-two basis `(2,0),(0,3)` has exterior covolume `6`.

Define `integralPrimitiveSubgroup Δ` by containment in the integer-coordinate lattice and saturation there: for `z∈Z^d` and a∈Z\{0}, az∈Δ implies z∈Δ. Its API is the zero/full-coordinate cases, integral-basis existence, rank at most d, strict rank growth for proper inclusions of primitive subgroups, and `integralPrimitiveSubgroup.mem_realSpan_iff`: an integer vector belongs to `span_R Δ` exactly when it belongs to Δ. For this equivalence, a real linear system with integral coefficients and right-hand side has a rational solution whenever it has a real solution; clearing denominators and saturation give membership in Δ. This is saturation inside `Z^d`; a nonzero subgroup is never saturated in the ambient real vector space. Define `shortIntegerVectorSet h B ε` as {x∈B: some `z∈Z^d\{0}` has `‖h(x)z‖_∞<ε`}; its API is threshold monotonicity and measurability for continuous h and measurable B. The integer quantifier makes it a countable union.
**Checks.**

- Z(1,1) is primitive in Z²; Z(2,0) is not, since 2(1,0) belongs and (1,0) does not.
- The zero subgroup is primitive, including d=0, but is excluded from the nonzero poset. The full coordinate lattice is primitive.
- For h=1, ε=1/2 gives an empty short-vector set; ε=2 gives all of B. In d=0 it is empty for every ε because no nonzero integer vector exists.

**Rank-increasing exterior extensions.** For d≥1, `h∈GL_d(R)`, a primitive subgroup `Δ⊂Z^d` of rank k and `v∈Z^d` with `v∉span_R Δ`, define `primitiveSpanExtension Δ v` as `Π=(span_R Δ+Rv)∩Z^d`, the saturation of Δ+Zv in `Z^d`. Prove that Π is primitive of rank k+1, and prove `primitiveExteriorCovolume_sat_extension_le`: writing `ν_h(D)` for its basis-independent exterior covolume, `ν_h(Π)≤dν_h(Δ)‖hv‖_∞`. The hypothesis is equivalently v∉Δ by `integralPrimitiveSubgroup.mem_realSpan_iff`. The basis b of Δ followed by v is an integral basis of Δ+Zv; its real independence gives the rank increase. This subgroup has finite positive index m=[Π:Δ+Zv], and its transformed exterior product is m times a representative of hΠ, up to sign. Thus `ν_h(Π)=‖hb_1∧⋯∧hb_k∧hv‖_∞/m`. Expanding each coordinate minor along hv bounds this wedge norm by `(k+1)ν_h(Δ)‖hv‖_∞≤dν_h(Δ)‖hv‖_∞`. Prove the finite-index identity on these exterior representatives, using integral change-of-basis determinants. In rank zero, `ν_h(0)=1` and `primitiveExteriorCovolume_sat_extension_zero_le` gives the sharper `ν_h(Π)≤‖hv‖_∞` from the rank-one formula and m≥1.
(Source: Kleinbock–Margulis §5, Lemma 5.1 and the proof of Theorem 5.2, printed p.14; the integral saturation and index identity express its discrete-supergroup comparison.)
*Needs:* `integralPrimitiveSubgroup`, `integralPrimitiveSubgroup.mem_realSpan_iff`, `primitiveExteriorCovolume_basisChange`, `primitiveExteriorCovolume_rank_one`, Mathlib `AddSubgroup.relIndex_eq_natAbs_det`, `Matrix.det_mul` and `Matrix.det_succ_column_zero`.
**Checks.**

- For d=2, h=diag(1/10,10), `Δ=Ze_1` and `v=e_1`, saturation leaves Π=Δ and `ν_h(Π)=1/10`, whereas `dν_h(Δ)‖hv‖_∞=1/50`. This violates the bound when the rank-increase hypothesis is omitted.
- With the same h and Δ but `v=e_2`, Π=Z² has `ν_h(Π)=1` and the bound reads 1≤2. Here `v∉span_R Δ` and the rank increases from one to two.
- With `v=2e_2`, Δ+Zv has index two in Π=Z². The wedge norm is two and `ν_h(Π)=2/2=1`; saturation divides by the index.
- For Δ=0 and `v=e_1` with the same h, `Π=Ze_1` and `ν_h(Π)=‖hv‖_∞=1/10`. The sharper rank-zero bound is an equality.

Prove `quantitative_nondivergence`: on a ball `B⊂R^s` with enlarged ball `3^d B`, `h:3^dB→GL_d(R)` continuous, every nonzero primitive Δ has `primitiveExteriorCovolume(hΔ)` (C,α)-good and supremum on B at least ρ, where 0<ρ≤1/d. Then for 0<ε≤ρ the proportion with a nonzero `hZ^d` vector of sup norm <ε is at most `dC(3^s N_s)^d(ε/ρ)^α`, with `N_s=`Mathlib `Besicovitch.multiplicity (Fin s → ℝ)`, its finite-dimensional packing/covering constant; use `Besicovitch.exist_disjoint_covering_families` rather than reconstructing the covering theorem. Prove `marked_primitive_chain_estimate` first: the primitive-subgroup poset has length d, its small-coordinate sets are locally finite, and the good-function covering estimate bounds failure of a marked chain by that constant. At a marked point x, append 0 and `Z^d` to its chain and, for any `v∈Z^d\{0}`, choose the first term `Δ_i` containing v. Then `v∈Δ_i\Δ_(i−1)`, so primitivity gives `v∉span_R Δ_(i−1)`. The extension Π=`primitiveSpanExtension Δ_(i−1) v` is contained in `Δ_i` and comparable with every chain term; marking gives `ν_(h(x))(Π)≥ε`. If `Δ_(i−1)≠0`, its chain bound `ν_(h(x))(Δ_(i−1))≤ρ` and `primitiveExteriorCovolume_sat_extension_le` give `‖h(x)v‖_∞≥ε/(dρ)≥ε`. If `Δ_(i−1)=0`, use `primitiveExteriorCovolume_sat_extension_zero_le` to get `‖h(x)v‖_∞≥ν_(h(x))(Π)≥ε` directly; the zero term's exterior norm one is not bounded by ρ. For `h(t)=u_t g`, the exterior coordinates are polynomials of degree ≤d², and `ρ=min(1/d,inf_Δ‖gΔ‖)>0` by exterior-lattice discreteness. This gives `unipotent_quantitative_recurrence`, with exponent 1/d² and a constant depending only on d. Apply ProbabilisticAndMetricNumberTheory §4.9b `mahler_relativelyCompact_iff` to the resulting shortest-vector lower bound to obtain 4.2.3, uniformly for every T>0.
(Source: Kleinbock–Margulis Theorem 4.1, pp.10–13, Theorem 5.2 and Theorem 5.3 with their proofs, pp.14–15; source labels the latter a theorem, not a corollary.)

4.2.1. `howe_moore` is ProbabilisticAndMetricNumberTheory §4.9a `howe_moore`, proved there from its abstract Cartan form `howe_moore_of_cartan`.

4.2.2. `moore_ergodicity` is ProbabilisticAndMetricNumberTheory §4.9a `moore_ergodicity`.

4.2.3. Prove `dani_margulis_nondivergence`: for d≥2, `X=SL_d(R)/SL_d(Z)`, a one-parameter unipotent subgroup `u_t`, x∈X and epsilon>0, there exists a compact K⊂X such that for every T>0, Leb`{t∈[0,T]:u_t x∈K}/T≥1−epsilon`.
K depends on x, epsilon and the flow. This is qualitative recurrence; no spectral rate or uniform compact set over all x is asserted.
(Source: Benoist2019, Fact 3.4, physical p.20.)
*Needs:* `unipotent_quantitative_recurrence`, ProbabilisticAndMetricNumberTheory §4.9b `mahler_relativelyCompact_iff`. The compact set is the shortest-vector sublevel complement, not a consequence of Minkowski alone.
**Checks.**

- A diagonal flow can diverge and cannot replace the unipotent flow.
- The statement controls every T>0 with a compact set containing the necessary initial trajectory segment.
- For the constant identity flow, a compact set containing x has occupation proportion one for every T>0.

**Algebraic support and shearing.** The measure-classification branch first treats a real linear algebraic G and a connected algebraic unipotent U, with Γ discrete and μ a U-invariant ergodic probability on G/Γ. Prove `minimal_algebraic_support`: a positive-measure algebraic subset of G contains a coset Px whose image supports μ, for a connected algebraic subgroup P containing U. Minimize dimension using Noetherianity; invariance and countably many Γ-translates identify the minimal cosets, and ergodicity selects one. The input `algebraic_probability_fixed_points` says that a probability invariant under a group generated by unipotents and real-split semisimple elements is supported on its fixed points in a real algebraic variety. A projective embedding and the attracting/escaping orbit alternatives prove the one-generator case; intersections prove the generated-group case. This applies also to the Grassmannian-valued stabilizer maps. Thus the later proof may assume connected G and Zariski-dense μ, without assuming the support is already homogeneous. Prove `transverse_recurrence_pairs`: for a sufficiently large-measure set Q, a local algebraic transversal L to an open subgroup F and a proper algebraic M⊊L, Zariski-dense F-invariant μ gives `g_j→1` in L\M with `Q∩g_jQ` nonempty. Local product coordinates and Fubini would otherwise concentrate positive measure on a proper algebraic coset.
(Source: Margulis–Tomanov, Lemmas 3.1 and 3.3 and Proposition 3.2, pp.356–358; real specialization. RepresentationTheory/LieGroups Layer 9 and the algebraic-group/Grassmannian suppliers provide the carriers.)
**Checks.**

- A Dirac probability on a fixed point has minimal support a point; positive measure does not imply full Zariski support.
- An invariant probability on a finite algebraic orbit must be supported on fixed points when the acting group is connected. A disconnected permutation group would violate this conclusion and is excluded.
- On a two-dimensional local product chart, Haar measure admits returns off any proper algebraic curve. A measure supported on that curve lacks the Zariski-density hypothesis.

Define `StronglyQuasiregularMap U G` as a rational map φ on a Zariski-open subset of U containing 1, with φ(1)=1, obtained locally uniformly as `α_j(u)g_jb_j(u)`. Here `g_j→1` lies outside `N_G(U)`, `α_j` are polynomial automorphisms of U of uniformly bounded degree, and `b_j` are rational U-valued maps; for each rational representation and U-fixed vector, the corresponding φ-orbit map extends polynomially. The API records the open domain, compact-uniform convergence, representation-polynomial extension, and independence of the Chevalley embedding used to construct it. Prove `quasiregular_rescaling`: conjugation dilations by a real-split semisimple s expanding U, together with `g_j`, produce a nonconstant φ after first-exit normalization and passage to a subsequence. Bounded degree makes coefficient convergence compact; a rational cross-section to G/U lifts the nonconstant polynomial limit. Prove `quasiregular_normalizes`: φ takes values in `N_G(U)`, and its image is unbounded modulo U. The rescaling step requires the explicit condition that `s^(-r_j)g_js^(r_j)` stays bounded. Prove `unipotent_weight_filtration_rescaling`: an algebraic embedding in `SL_N` with a weight filtration adapted to Lie(U) arranges `N_G(U₀)∩W⁻(s)={1}` for the limiting U₀, which supplies that condition. It is not true for arbitrary choices of s and `g_j`.
(Source: Margulis–Tomanov §5, pp.359–362, Lemma 6.1, pp.362–363, the condition preceding Lemma 6.7, p.367, and Lemma 6.8, pp.369–370.)
**Checks.**

- In SL₂, write u(t)=[[1,t],[0,1]] and `g_ε=[[1,0],[ε,1]]`. For a≠−1 and ε≠0, `u(a/ε)g_εu(−a/(ε(1+a)))=[[1+a,0],[ε,(1+a)⁻¹]]`. Its limit is the nonconstant diagonal map with entries 1+a and (1+a)⁻¹; it normalizes U but is not U-valued.
- At a=0 the limit is 1; at a=1 it is diag(2,1/2). At a=−1 the rational cross-section is undefined, so a globally regular G-valued map is not asserted.
- `u(2)u(−2) = l(2)l(−2) = 1`. At `a = 1, ε = 1/2` the product is `[[2,0],[1/2,1/2]]`. At `a = −2` the limit is `diag(−1,−1)`, of determinant one; the formal diagonal at `a = −1` is the zero matrix, which is not in `SL₂`.
- For U={1}, `N_G(U)=G` and no `g_j` outside the normalizer exists. A constant limit cannot substitute for the nonconstant rescaling theorem.

**Finite Poisson sampling.** For a measurable space X, a finite measure μ and intensity a≥0, define `finitePoissonConfiguration a μ` on `Σ_(n∈N)Xⁿ` by mixing the product measures (μ/μ(X))ⁿ with the existing Mathlib `ProbabilityTheory.poissonMeasure (a μ(X))`. At μ(X)=0 all mass is on the empty configuration, so no positive-mass assumption is needed. Define `configurationCount A (n,x)=Σ_(i<n)1_A(x_i)`, counting repetitions. Its API is measurable evaluation on measurable A, count on the universe, monotonicity, and additivity on disjoint sets. The sampling API is probability normalization, `finitePoissonConfiguration_count` (count in A has Poisson parameter aμ(A)), `finitePoissonConfiguration_indep_counts` for disjoint measurable sets, and `finitePoissonConfiguration_campbell`: the expected sum of an integrable real f over the configuration is a∫f dμ. Define `configurationMeasure (n,x)=Σ_(i<n)δ_(x_i)`, the finite point measure of a configuration on an arbitrary measurable space, which keeps a repeated point with its multiplicity. Its API is `configurationMeasure_apply` (on a measurable A its value is `configurationCount A`, so every value is a natural number), `configurationMeasure_univ` (it is a finite measure of total mass n), invariance under permuting the tuple, compatibility with pushforward along a measurable map, and `measurable_configurationMeasure` (measurability into the Giry σ-algebra on `Measure X`). On a topological space it is in particular finite on compact sets. Two window statements complete the sampling API. Restriction: for a measurable B, the image of `finitePoissonConfiguration a μ` under (n,x)↦ the restriction of `configurationMeasure (n,x)` to B equals the image of `finitePoissonConfiguration a (μ.restrict B)` under `configurationMeasure`. Independence: for pairwise disjoint measurable B_1,…,B_k, the k restricted point measures are independent random elements of `Measure X` with its Giry σ-algebra (`ProbabilityTheory.iIndepFun`). Prove the count, independence and window statements together: given n points, the numbers of points in finitely many disjoint measurable sets A_i and in the rest of X are multinomial with cell probabilities μ(A_i)/μ(X), and, given these numbers, the points in different cells are independent, those in A_i having law μ restricted to A_i and normalized; mixing over a Poisson number of trials of parameter aμ(X) gives independent Poisson numbers of points of parameters aμ(A_i), hence independent samples of `finitePoissonConfiguration a (μ.restrict A_i)` in the cells. Prove `finitePoissonConfiguration_campbell` by conditioning on the number of points: when μ(X)>0, given n points the expected sum is n∫f dμ/μ(X) and the expected number of points is aμ(X), while at μ(X)=0 both sides vanish. The sum of |f| has the finite expectation a∫|f|dμ, which justifies the interchange; by `configurationMeasure_apply` the same identity is the expected integral of f against the point measure. All products use the measurable sigma-type carrier, not an unspecified random subset. The greedy covering construction uses precisely these finite-window samples; it requires no construction of a process on the whole noncompact group. (Source: Lindenstrauss, *Pointwise theorems for amenable groups*, author manuscript dated 31 January 2001, proof of Lemma 2.1, pp.7–13; Last–Penrose, *Lectures on the Poisson Process*, Proposition 3.5 and its proof, p.21, for the Poisson mixture of multinomial counts, and Theorem 5.2, p.39, the restriction theorem, of which the two window statements are the finite-intensity case; the count law is Mathlib's `ProbabilityTheory.poissonMeasure`.)
*Needs:* Mathlib `ProbabilityTheory.poissonMeasure`, `MeasureTheory.Measure.pi`, `ProbabilityTheory.iIndepFun` and the Giry σ-algebra on `Measure X`.
**Checks.**

- Zero μ gives count zero with probability one. For a=1 and `μ=δ_*` on a singleton, the universe count has Poisson parameter 1, even though a configuration may repeat the point.
- On two points with counting measure and a=2, the count at either point has parameter 2 and the two counts are independent; the universe count has parameter 4.
- The configuration (0,1,0) has count 2 in {0}; (0,0) has count 0 in the empty set; the empty configuration has universe count 0.
- For a=1 and `μ=δ_*` the configuration (*,*) has point measure `2δ_*`: the image law charges point measures with multiplicities, not only simple ones. For a=0 the image law is the Dirac mass at the zero measure, for every μ.
- On two points with counting measure and a=2, the restrictions to {0} and {1} are independent, each Kδ_i with K Poisson of parameter 2, which is the point-measure law of `finitePoissonConfiguration 2 δ_i`. With the number of points fixed at two instead of Poisson, the two counts always sum to two, so the restrictions are dependent and the count in {0} is binomial of parameters 2 and 1/2: the Poisson mixing is what makes the window statements true.
- For the same counting measure and a=1, the restriction to B={0} has count parameter 1 = aμ(B). Rescaling μ restricted to B back to the total mass μ(X)=2 would give parameter 2, so the restricted sample keeps the intensity a and the unnormalized measure μ restricted to B.
- For μ(B)=0 the restriction is the zero measure almost surely, which is the point measure of the empty configuration that `finitePoissonConfiguration a (μ.restrict B)` samples with probability one.

**Averaging and additional measure invariance.** Construct `ActionErgodicKernel μ U` as a measurable probability kernel whose integral is μ and whose values are U-invariant and U-ergodic almost everywhere, with the integral identity for every integrable observable and uniqueness modulo the invariant σ-algebra. Its defining invariant-set identity is `κ(x,A)=1_A(x)` almost everywhere for every μ-essentially U-invariant measurable A; this ties the component to x. `exists_actionErgodicKernel` first treats countable groups on nonempty standard Borel probability spaces, with measurable action and invariant measure. A countable dense subgroup and continuity in L¹ give the locally compact, second-countable continuous-action extension. The API is `ActionErgodicKernel.integral`, `ActionErgodicKernel.const_of_ergodic`, a.e. uniqueness, and restriction to a conull invariant set. Use Mathlib's standard-Borel conditional kernels and conditional expectation, and prove the invariant-kernel/ergodicity adapter by a countable generating algebra; the exchangeability-specific decomposition is not a supplier for arbitrary U-actions. Define `normalizedActionAverage η A f x` as `(η(A))⁻¹∫_A f(ux)dη(u)`, and `AveragingSequence μ η A κ` by positive finite Haar volume and a.e. convergence of the normalized `A_j` averages of every compactly supported continuous observable to its component integral. Its API includes null-set independence, a countable dense observable test, conjugation transport with its Haar Jacobian, and convergence for approximated averaging sets. Define `TemperedFolnerSequence`: compact measurable `A_j` of positive finite Haar volume, a uniform bound `η(⋃_(k<j) A_k⁻¹A_j)≤Cη(A_j)`, and `η((KA_j)△A_j)/η(A_j)→0` for compact K containing 1. The API includes tail/subsequence stability, scalar-Haar invariance, and the finite-group constant-universe case. The thickening condition changes when `A_j` is changed by a null set, so it is verified for compact windows only. Prove `expanding_unipotent_temperedFolner`: for a compact A⊂U of positive Haar volume and s expanding all of U, the sets `A_j=s^jAs^(-j)` form a tempered Følner sequence. Conjugation by `s^j` multiplies Haar measure on U by a constant, so `η((KA_j)△A_j)/η(A_j)=η((K_jA)△A)/η(A)` with `K_j=s^(-j)Ks^j`; the `K_j` shrink to 1, and the ratio tends to zero because the closed thickenings V̄A of the compact set A decrease to A as the neighbourhood V of 1 shrinks. For k<j, `A_k⁻¹A_j=s^j(s^(k−j)A⁻¹s^(j−k))As^(-j)` lies in `s^jBAs^(-j)`, with B the compact closure of `⋃_(m≥1)s^(-m)A⁻¹s^m`, which gives the tempering constant C=η(BA)/η(A). Prove `tempered_action_maximal_inequality`: for λ>0 the measure of `{x:sup_j |average_j f(x)|>λ}` is at most 2(1+C)‖f‖₁/λ. First prove the finite-cover selection bound using independent finite Poisson samples on compact possible-center sets, with expected multiplicity conditioned on being positive ≤1+δ and expected covered mass ≥δ/(1+Cδ) times the center mass. The needed finite Poisson law is `finitePoissonConfiguration` with normalized-Haar locations on each compact center set; its restriction and independence statements, applied to the centers left uncovered by the independent later stages, and `finitePoissonConfiguration_campbell` supply the calculation. Transference integrates this bound over the action. Prove `tempered_action_pointwise`: averages converge a.e. to conditional expectation on the invariant σ-algebra. Bounded coboundaries have zero limit by Følner invariance and span a dense subspace of the conditional-mean-zero L¹ space; the maximal inequality extends convergence to that closure. The component-kernel identity identifies the limit. This is distinct from the L² mean ergodic theorem. Prove `expanding_unipotent_averages`: for a measurable relatively compact A⊂U of positive Haar volume, the sets `A_j=s^jAs^(-j)` form an `AveragingSequence`. For compact A this is `expanding_unipotent_temperedFolner` with `tempered_action_pointwise` and the component-kernel identity. In general choose a compact C⊆A with η(A∖C)≤εη(A) by inner regularity; the constant scaling gives `η(A_j∖C_j)/η(A_j)=η(A∖C)/η(A)`, so the `A_j`- and `C_j`-averages of a bounded observable differ by at most `2ε‖f‖_∞` for every j and x, and letting ε→0 along a sequence gives almost-everywhere convergence. Then prove `uniform_unipotent_averaging_set`: for each δ>0 there is a compact M of μ-measure >1−δ on which all these averages converge uniformly, simultaneously for a countable dense set of observables and for a countable family 𝒞 of compact windows of positive volume such that every measurable relatively compact window A of positive volume has members C∈𝒞 with η(A△C)/η(A) arbitrarily small. Egoroff, applied to the countably many pairs (f,C) of compact-window averages, and inner regularity of μ give M. Since `η(A_j△C_j)/η(A_j)=η(A△C)/η(A)` for every j, the averages over `A_j` and `C_j` of a bounded observable differ by at most `2‖f‖_∞η(A△C)/η(A)`, uniformly in j and x; this extends the uniform convergence on M from 𝒞 to every such A.
(Source: Margulis–Tomanov Definition 7.1 and Lemmas 7.2–7.3, pp.370–372. Lindenstrauss, author preprint dated 31 January 2001, Definition 1.1 and Theorem 1.2, p.2, Lemma 2.1 and its finite-Poisson construction, pp.7–13, Theorems 3.2–3.3 and proofs, pp.20–22, supplies the maximal/pointwise route just stated. The finite-Poisson and invariant-kernel constructions precede the averaging API.)
**Checks.**

- For an ergodic probability all component integrals are the ordinary μ-integral; for a mixture of two distinct invariant ergodic probabilities they retain the component parameter.
- On R acting on R/Z by translations, normalized averages on [0,T] of exp(2πix) tend to zero; the constant observable has average one for every T.
- A singleton averaging set has Haar volume zero in a positive-dimensional U and is excluded. L² convergence alone does not provide the uniform M used in the next target.
- For the trivial action on two equiprobable points, `κ(x)=δ_x` is the component kernel and its singleton-group averages reproduce f(x). The constant kernel κ(x)=μ is stationary but is not a component kernel and its predicted average fails on (1,−1).
- For the full permutation action on those points, κ(x)=μ and averaging over the whole finite group gives zero on (1,−1) and one on the constant observable. The constant whole-group sequence is tempered Følner; a singleton sequence in that nontrivial group is not, and the empty sequence fails positivity. Empty-set averages are zero and cannot be used by the convergence theorem.
- In (ℝ,+) with the dilation t↦2t, the window A=[0,1]∪(ℚ∩[2,3]) is measurable, relatively compact and of measure one, but not compact. With `L=2^j` and K=[−1,1], for j≥2 the set `K+A_j=[−1,L+1]∪[2L−1,3L+1]` has measure 2L+4, so `η((K+A_j)△A_j)/η(A_j)=(L+4)/L→1` and the dilates are not a Følner sequence. The rational part is null, so the averages over `A_j` equal those over the dilates of [0,1], and `expanding_unipotent_averages` holds for A through the compact window [0,1].

Prove `quasiregular_measure_enlargement`: if `x_j→x`, `x_j` and `g_jx_j` lie in a common uniform-averaging M, and `g_j` has the bounded-conjugate rescaling condition, then the U-ergodic component at x is invariant under φ(U). The proof compares the two averages after the rational changes of parameter `b_j`; local invertibility and uniform Jacobian convergence on compact subsets control both their domains and weights. A bare weak limit of `g_j` does not imply this invariance. Enlarge a maximal unipotent measure stabilizer by these φ-values. Prove `maximal_leaf_transversality`: in the presence of the resulting real-split s, returns transverse to the maximal expanding unipotent stabilizer must have contracting transverse depth strictly larger than the depth inside that stabilizer; otherwise the same averaging argument creates a new unipotent measure symmetry, contradicting maximality. Recurrent s-orbits then give `opposite_leaf_support`: a conull Y meets each contracting W⁻(s)-leaf only in the corresponding U⁻(s)-leaf. The maximal stabilizer is a measurable Grassmannian-valued map; algebraic fixed-point reduction makes it constant on the relevant ergodic component.
(Source: Margulis–Tomanov Basic Lemma 7.5 and its proof, pp.372–376, Proposition 8.2, pp.377–378, Proposition 8.3 and Corollary 8.4, pp.378–380.)

**Entropy and Haar measure on leaves.** Define `SubordinatePartition μ V Y` by a measurable label X→Y into a standard Borel space Y. Almost every atom lies in one V-orbit, is contained in Kx for some compact K⊂V, and contains Ux for an open identity neighborhood U⊂V. Thus Y may be uncountable; a countably generated partition is not a partition with countably many atoms. Its API gives the atom-in-orbit property, relabeling by a measurable isomorphism, transport by a normalizer, and passage to an absolutely continuous measure. For the conditional kernel of an atom use Mathlib `ProbabilityTheory.condDistrib id label μ`; standard-Borel disintegration supplies it, and the measurable-diagonal argument supplies the atom evaluation. Do not require a compact preimage in V when the orbit has a noncompact stabilizer.

For a measurable label with countably many values define `countablePartitionEntropy μ label` as the extended nonnegative sum of `−p_i log p_i`, `p_i=μ(label⁻¹{i})`, with 0 log 0=0. For measurable countable labels a,b, define `conditionalPartitionEntropy` as `Σ_(i,j) p_ij log(p_j/p_ij)`, including zero-mass cells with contribution zero. On labels with finitely many values these are ProbabilisticAndMetricNumberTheory §5.1a's finite-label entropy and conditional entropy, its targets labelEntropy and condLabelEntropy, whose chain rule, alphabet bound and additivity for independent labels are used without restatement. Their API is the comparison with these finite sums, chain rule, label-isomorphism invariance, and addition for independent labels. Define `iteratedPartitionLabel T a n` by `(a(x),a(Tx),…,a(T^(n−1)x))`. Define `partitionEntropyRate` as `inf_(n≥1) H(join_n a)/n`, and prove this is the limit for a measure-preserving T when H(a)<∞, using the chain-rule subadditivity and Fekete's lemma. Define `measureEntropy μ T` as the supremum of these rates over measurable labels into N with finite entropy; any countable label space embeds in N. The value is in [0,∞], so infinite entropy is retained.

For general standard-Borel labels define `atomInformation p` to be ∞ at p=0 and −log p otherwise, and define `conditionalLabelEntropy μ a b` by integrating this information for the conditional probability of a(x)'s atom in the conditional kernel given b(x). Prove that this agrees with the countable formula above and is unchanged by a.e. replacement of the kernel. This version states H(sη|η) for subordinate partitions with uncountably many atoms. It does not assign zero information to a zero-probability atom. Prove the chain rule, entropy invariance under conjugacy and `entropy_inverse`. For a label a representing η, the translated partition sη has label x↦a(s⁻¹x). Call η increasing when (sη)(x)⊆η(x) almost everywhere; this fixes the refinement direction. Use natural logarithms for entropy and Haar modulus throughout.
(Source: Margulis–Tomanov §9.3, pp.381–383, measurable partitions and conditional entropy; Mathlib `ProbabilityTheory.condDistrib` supplies the conditional kernel.)
**Checks.**

- One atom has entropy zero; a fair binary label has entropy log 2; independent fair binary labels have conditional entropy log 2, while conditioning a label on itself gives zero. The empty zero-measure label gives zero.
- Iterating a fixed binary label under the identity gives (i,i,i); iterating the two-point flip from 0 gives (0,1,0). Both transformations have entropy zero. A fair two-sided Bernoulli shift has coordinate-label rate and measure entropy log 2; a definition returning zero for every transformation fails this case.
- The uniform probability on `{0,1}²` with the identity label has entropy `2 log 2`. The length-zero itinerary is the empty function, and the entropy rate and measure entropy of a Dirac probability and of the zero measure are `0`.
- `atomInformation` is `∞` at `0`, `0` at `1` and `log 2` at `1/2`.
- A nonatomic uniform probability on [0,1), with the point label conditioned on a constant, has conditional-label entropy ∞. Conditioning the point label on itself has entropy zero. The singleton Dirac probability has zero conditional entropy in either case.
- For the trivial action on two points, the singleton partition is subordinate and the constant partition is not. For translations of R, the singleton partition fails the neighborhood condition at a Dirac point; the floor label is subordinate at `δ_(1/2)`, with compact orbit pieces and an identity neighborhood. At zero μ all a.e. requirements are vacuous.

**Kac return times.** Define `positiveReturnTime T A x : ℕ∞` as the infimum of the positive integers `n` with `T^[n] x ∈ A`, with value `∞` if there is no return. For measurable `T` and measurable `A`, prove `measurable_positiveReturnTime`; its finite sublevel sets are finite unions of inverse images of `A`. Prove `kac_return_time_integral`: on a probability space, for a measurable equivalence `T : X ≃ᵐ X` with `Ergodic T μ`, and measurable `A` with `0 < μ A`, the return time is finite almost everywhere for `μ.restrict A`, its real value is integrable there, and `∫ x in A, (positiveReturnTime T A x).toNat dμ = 1`. The conversion to a natural number is used only after the almost-everywhere finiteness statement. Thus the mean for the conditional probability on `A` is `1/μ(A)`, whereas the unnormalized integral is `1`. The proof partitions `A` by first-return levels; invertibility makes the tower levels disjoint and ergodicity makes their union conull.
(Source: Hochman, *Notes on ergodic theory*, 5 July 2017, §3.3, Theorem 3.3.1 and proof, printed pp.18–19.)
*Needs:* Mathlib `Ergodic`, measurable equivalences, the recurrence API in `Dynamics.Ergodic.Conservative`, and countable additivity/integration on disjoint towers.
**Checks.**

- On a probability singleton with `T=id` and `A=univ`, every positive return time is `1` and its integral is `1`.
- On the fair two-point flip with `A={0}`, the return time on `A` is `2` and its unnormalized integral is `1`; the conditional mean is `2`.
- For the identity on two equiprobable points and `A={0}`, the integral is `1/2`; this nonergodic map fails the theorem's hypothesis. For `A=∅` the integral is `0`, so positive measure is essential.

Prove `contracting_subordinate_entropy`: on G/Γ for a real algebraic matrix group G and discrete Γ, let s have real-split adjoint action with positive eigenvalues and let μ be an s-invariant, s-ergodic Borel probability. Put W⁻(s)={w:sⁿws⁻ⁿ→1}, the full contracting horospherical group. There is a standard-Borel label space `Y_W` and an increasing `SubordinatePartition μ W⁻(s) Y_W`, denoted `η_W`, with `H(sη_W|η_W)=h_μ(s)`. Local leaf boxes and first returns construct `η_W`; Kac's return-time identity gives integrability, and a dyadic-level partition with integrable logarithmic mesh gives the finite-entropy fine partition. This mesh theorem is constructed without assuming a finite generator on a noncompact quotient. The same recurrence construction proves that W⁻(s)→W⁻(s)x is injective for almost every x, as required for the leaf-Haar comparisons below.
(Source: Margulis–Tomanov Lemma 9.2 and Proposition 9.3 with its remark, pp.381–383.)
*Needs:* the entropy and standard-Borel disintegration API above, local horospherical boxes, recurrence, `kac_return_time_integral` and the integrable-mesh construction.
**Checks.**

- For Haar probability on SL₂(ℝ)/SL₂(ℤ) and s=diag(eᵗ,e⁻ᵗ), t>0, W⁻(s) is the full lower-unipotent group and `H(sη_W|η_W)=h_μ(s)=2t`.
- An s-ergodic measure on a periodic s-orbit has total entropy zero; its full-leaf conditional measures may be point masses.
- Replacing W⁻(s) by {1} does not compute total entropy: the point partition has conditional entropy zero even for the preceding positive-entropy Haar action.

Prove `leaf_entropy_bound_and_equality`: in the same homogeneous setting, for an s-invariant Borel probability μ, a closed V⊂W⁻(s) normalized by s, and its own increasing `SubordinatePartition μ V Y_V`, denoted `η_V`, one has `H(sη_V|η_V)≤log α(s⁻¹,V)`. Equality is equivalent to the conditional measures on `η_V`-atoms being normalized restrictions of Haar measure on Vx, and equivalent to μ being V-invariant. Here α(s⁻¹,V) is the Haar scaling factor of v↦s⁻¹vs. Recurrence gives a.e. free contracting leaves; compare conditional atom weights with Haar atom weights by the log-sum inequality. The Haar weights sum to at most one; equality forces proportionality on every refinement. The integral of the logarithmic normalization coboundary is zero, by truncation and the pointwise ergodic theorem. Contracting iterates exhaust the V-leaf, so the conditional-Haar conclusion yields global V-invariance. This conditional entropy is indexed by V and `η_V`.
(Source: Margulis–Tomanov Lemmas 9.4–9.5 and Proposition 9.6, pp.383–385.)
*Needs:* increasing V-subordinate partitions, a.e. freeness by contracting recurrence, standard-Borel conditional measures and the entropy chain rule.
**Checks.**

- For the positive-entropy Haar example above, the full lower-unipotent V has α(s⁻¹,V)=e²ᵗ and `H(sη_V|η_V)=2t`. Reversing the modulus gives an impossible negative bound.
- For V={1}, `η_V` is the point partition and `H(sη_V|η_V)=log α(s⁻¹,V)=0` for every s-invariant probability. V-invariance here imposes no condition on total entropy.
- A periodic s-orbit has leaf entropy zero, strictly below 2t for the positive-dimensional lower-unipotent leaf in SL₂(ℝ); an inequality alone does not imply leaf-Haar conditionals.

Prove `contracting_leaf_support_reduction`: for μ s-invariant and s-ergodic as in `contracting_subordinate_entropy` and closed normalized V⊂W⁻(s), construct an increasing V-subordinate `η_V` by `η_V(x)=η_W(x)∩Vx`, using the a.e. free W⁻-leaf coordinates and standard-Borel local coset labels. Prove `H(sη_V|η_V)≤H(sη_W|η_W)=h_μ(s)`. If there is a measurable conull set Z with Z∩W⁻(s)x⊆Vx for every x∈Z, the two partitions agree on Z modulo μ-null sets, and their conditional entropies are equal. Thus under this support hypothesis `h_μ(s)≤log α(s⁻¹,V)`, with equality equivalent to V-invariance. Without the support hypothesis, V-invariance gives only the lower bound `h_μ(s)≥log α(s⁻¹,V)`. The kernel and entropy comparison uses agreement on Z; it does not require the ambient atoms of `η_W` to be V-orbit pieces.
(Source: Margulis–Tomanov Theorem 9.7 and its partition-intersection proof, p.385.)
*Needs:* `contracting_subordinate_entropy`, `leaf_entropy_bound_and_equality`, the local coset-label construction and conditional entropy invariance under a.e. partition agreement.
**Checks.**

- For V=W⁻(s), Z=G/Γ satisfies the support hypothesis and `η_V=η_W`; Haar probability realizes equality.
- For V={1}, the positive-entropy Haar example fails the support hypothesis: no conull Z meets each full lower-unipotent leaf in at most one point. Its zero V-leaf entropy therefore gives no zero-total-entropy conclusion.
- For an s-ergodic periodic-orbit probability, its finite orbit is a conull Z meeting each contracting leaf in at most one point. With V={1}, support reduction gives total entropy zero.

These targets prove `unipotent_measure_classification_algebraic`: after minimal-support reduction, let N be the maximal normal unipotent-generated measure stabilizer. If U⊄N, shearing enlargement supplies s with α(s,F(s))≥1. Disintegrate into s-ergodic components; generalized Mautner invariance gives U⁺-invariance, and opposite-leaf support supplies the conull-set hypothesis of `contracting_leaf_support_reduction`, which compares the full W⁻ partition with the U⁻ partition and gives the matching upper bound on total entropy. Since h(s)=h(s⁻¹), the bounds force equality and thus U⁻-invariance. Transverse recurrence and maximality then force U⁻=W⁻, and the total adjoint modulus one forces U⁺=W⁺. This contradicts maximality of N. Hence U⊂N; lift μ to G, use normality and unimodularity of N, and take the closure of NΓ to identify μ as Haar probability on a closed orbit. For a connected algebraic group H generated by unipotent subgroups, prove `maximal_unipotent_ergodicity`: an H-ergodic probability is ergodic for a maximal unipotent V⊂H. Pass to the Koopman representation, use the unipotent radical and a Levi decomposition, and apply Howe–Moore (ProbabilisticAndMetricNumberTheory §4.9a `howe_moore`) in each noncompact semisimple factor to show that V-fixed vectors are H-fixed. Compact anisotropic factors cannot occur in a unipotent-generated H. Then the unipotent classification applies to V; do not assume H itself is unipotent. For the real Lie-group statement, prove `semisimple_algebraic_envelope`: a connected linear semisimple real G identifies with the identity component of the real points of its algebraic envelope. Regard μ as a probability on the larger quotient; its measure stabilizer stays in the component carrying its support. This finite-component adapter preserves closed orbits and their normalized measures.
(Source: Margulis–Tomanov Theorem 1, p.347, Lemmas 10.1–10.2 and proof in §10, pp.386–387; the generated-subgroup extension and real-envelope reduction must preserve the stated U-ergodicity and quotient measure.)

**Semisimple algebraic envelope.** Prove `semisimple_algebraic_envelope`: for a connected closed matrix Lie subgroup `G⊂GL_d(R)` with semisimple Lie algebra, its real Zariski closure H is semisimple and G=H(R)⁰. Use RepresentationTheory/LieHighestWeight Layer 5 for complete reducibility of the complexified defining representation. Its irreducible summands are preserved by H, and the determinant on each summand is one: its derivative is a character of a perfect Lie algebra and G is connected. A connected abelian normal subgroup A of H has finitely many common-eigenvector weights. Connected H preserves each weight space; irreducibility makes A scalar on each summand. The determinant-one condition makes those scalars finite roots of unity, so connected A is trivial. The last nonzero derived subgroup of a nontrivial connected solvable radical would be such an A; hence H is semisimple. Prove `matrix_lie_normalizer_algebraic`: preserving Lie(G) is a polynomial condition on a matrix and its inverse; connected G is generated by exponentials, so preserving its Lie algebra is equivalent to normalizing G. Consequently H normalizes G. Semisimple Lie ideals give a complementary centralizing factor C up to finite central isogeny; `G=C_H(C)⁰`. This centralizer is algebraic and has exactly Lie(G), proving G=H(R)⁰. The real points H(R) have finitely many connected components: a cylindrical decomposition adapted to the defining polynomials of H (RealAlgebraicGeometry Layer 6) partitions H(R) into finitely many cells, each connected by Layer 6's induction on Layer 5's `stack_connected`, so each component is a union of cells and H(R)⁰ has finite index; and RepresentationTheory/LieGroups Layers 2 and 4 supply the subgroup/Lie-algebra correspondence. No statement for an arbitrary connected abelian matrix group is inferred.
(Source: Morris, Theorem A4.9, p.436, and Corollaries A7.7–A7.8, pp.443–444; the complete-reducibility and normalizer steps above make explicit the inputs of that proof.)
**Checks.**

- SL₂(R) is connected and already algebraic. SO(2,1)⁰ has the same Lie algebra as SO(2,1) but is only its identity component; the full real-point group cannot replace the conclusion.
- The trivial group has zero semisimple Lie algebra and trivial envelope, including the zero-dimensional defining representation.
- The graph t↦diag(exp(t),exp(√2t)) is a closed connected abelian matrix group whose Zariski closure is a two-dimensional torus. Its Lie algebra is not semisimple; dropping that hypothesis gives the wrong dimension.

**Borel density needed by the arithmetic reduction.** Prove `borel_density_unipotent_generated`: if a connected real algebraic matrix group H is generated by real one-parameter unipotent subgroups, Γ⊂H is a lattice, and ρ is a rational finite-dimensional representation, every Γ-invariant linear subspace is H-invariant. For a d-dimensional subspace W, map H/Γ equivariantly to the projective space of `Λ^dρ` by `hΓ↦[Λ^dρ(h)W]` and push its finite invariant probability forward. For a unipotent generator u, write ρ(u)=1+N. If r is maximal with `N^rv≠0`, `(1+N)^nv/n^r` tends projectively to `[N^rv]`, which is fixed. Poincaré recurrence forces almost every starting line to equal this limit. Thus the probability is supported on fixed lines for every generator; closedness, second countability and a countable dense family of generators give simultaneous invariance. The orbit map's continuous image and Haar full support then put W in that fixed locus. Degree-by-degree, the finite-dimensional space of polynomials vanishing on Γ is Γ-stable. Apply the invariant-subspace result to right translation and evaluate at the identity to show all those polynomials vanish on H. This proves `borel_density_zariski` directly from the recurrence argument.
(Source: Morris, Theorem 4.5.1(2), pp.56–57, Proposition 4.6.3 and its proof, pp.61–62; this is the algebraic, unipotent-generated specialization.)
**Checks.**

- For H=SL₂(R), Γ=SL₂(Z), a polynomial vanishing on Γ vanishes on H. The vector fixed by both integral upper and lower elementary unipotents is fixed by H.
- For a compact rotation group, normalized probability on a nontrivial projective orbit need not be supported on fixed points. Such a group fails the unipotent-generation hypothesis.
- For the trivial representation every subspace is invariant; the zero subspace uses Λ⁰ and causes no exception. An infinite-volume quotient supplies no invariant probability for the recurrence argument.

**Linearization of singular homogeneous orbits.** Fix a right-invariant Riemannian metric on a real matrix Lie group G and a lattice Γ. Define `FiniteVolumeZariskiSubgroup Γ` to consist of connected closed H⊂G with H∩Γ a lattice and Ad(H∩Γ) Zariski dense in Ad(H). Define `homogeneousWedge H` as an oriented unit vector `p_H∈Λ^(dim H)Lie(G)` spanning `Λ^(dim H)Lie(H)`. Define `homogeneousWedgeOrbitMap H g` as `(Λ Ad g)p_H`. Its API is change of orientation, equivariance, stabilizer `N_G¹(H)={g∈N_G(H):det(Ad g|Lie H)=1}`, and norm equal to the ratio of the translated homogeneous-orbit volumes. Quotient by p↦−p when the Γ-normalizer reverses orientation; this does not identify wedges of different magnitudes. For a subgroup U generated by unipotent flows, define `singularHomogeneousSet H U` as the union of N(F,U) over proper F in this family contained in H, where N(F,U)={g:U⊂gFg⁻¹}. Define `homogeneousWedgeRepresentatives H A` as `{g p̄_H:gΓ∈A}`. Its API gives image of a singleton, monotonicity, Γ-representative independence, and the relation `N(H,U)=η_H⁻¹(V(H,U))`, `V(H,U)=span_R η_H(N(H,U))`. The last follows from the linear equations u∧p=0 for u∈Lie(U).
(Source: Shah1994, Notations 2.15, 2.17, 2.25, pp.22–23, 26; Theorem 2.23 and Proposition 2.24, pp.25–26.)
**Checks.**

- For H={1}, `p_H=1` in Λ⁰, `η_H` is constant, N(H,U) is empty for nontrivial U and all of G for trivial U; the singular set is empty.
- For H=G, unimodularity gives constant `η_H`. Its representative set on a nonempty subset is a singleton, while the representative set of the empty subset is empty.
- For the upper unipotent subgroup in SL₂(R), `p_H` is a positive multiple of E₁₂. Its SL₂(Z)-conjugates have integral coordinates after one fixed rescaling; `p_H` and `2p_H` remain distinct even in the orientation quotient. The periodic orbit U/(U∩SL₂(Z)) is a circle.

Prove `boundedVolumeSubgroupFiniteness`: for every c>0, only finitely many H in `FiniteVolumeZariskiSubgroup Γ` have homogeneous-orbit Riemannian volume<c. Prove `homogeneousWedgeProperness`: `Γp_H` is closed discrete and `gΓ_H↦(gΓ,g p_H)`, `Γ_H={γ∈Γ:γp_H=p_H}`, is proper. The volume-ratio identity and bounded-volume finiteness make its wedge orbit locally finite; compact lifts of compact quotient sets then give properness. The unoriented version follows by the finite orientation quotient. In particular representatives over a compact quotient set form a closed set. `boundedVolumeSubgroupFiniteness` is a target here with source Dani–Margulis 1993, Theorem 5.1; Shah's Proposition 2.16, p.22, invokes that theorem without proving it. The volume claim does not follow merely from countability of H.

Prove `finiteVolumeOrbitEnvelope`: for a connected real Lie group G, a lattice Γ, a subgroup L generated by Ad-unipotent flows and x∈G/Γ, the smallest closed subgroup F⊃L for which Fx is closed exists; `F∩G_x` is a lattice. The L-action on Fx is ergodic and some one-parameter Ad-unipotent subgroup in L acts ergodically there. Every finite-dimensional real representation of F that is unipotent on these generators has Zariski-dense image of `F∩G_x`. Here the one-parameter conclusion includes the trivial subgroup only on a one-point orbit. The minimum uses local finiteness of intersections of closed finite-volume orbits, rather than arbitrary intersections of closed subsets.

Its proof requires `unipotentPropertyD`: for a unipotent subgroup U of G, every locally finite U-invariant measure on G/Γ admits a countable U-invariant measurable partition into sets of finite measure. The element statement is the cyclic-subgroup specialization. `unipotentRadicalStructure` gives every connected closed subgroup H generated by Ad-unipotent flows a Levi decomposition H=S·N, with S semisimple without compact factors and N the unipotent radical. Choose a maximal unipotent subgroup W of S and apply property D to the single unipotent subgroup U=WN. The finite-measure partition indicators lie in L² and are simultaneously WN-fixed; Mautner makes them H-fixed, extending property D to H. The normal Mautner envelope H of L in F acts ergodically on the locally finite relatively invariant Haar measure of Fx, since `HF∩G_x` is dense in F. Property D forces that measure to be finite, hence F unimodular. Mautner returns L-ergodicity. A separate `unipotentErgodicOneParameterSelector` chooses an ergodic flow in an ergodic unipotent action; the semisimple case first uses normal closure and Mautner. The projective exterior-power recurrence argument proves the representation-density assertion. `unipotentPropertyD` and `unipotentErgodicOneParameterSelector` are targets here, with the sources Shah cites below; they do not follow from the lattice-space estimate. (Shah1994, Theorem 2.4, Definition 2.5 and Proposition 2.6, p.18; Lemma 2.9, p.19; proof of Theorem 2.4, pp.21–22; Propositions 2.8–2.13, pp.18–21. Proposition 2.6 invokes Dani1984 Theorem 4.3, while Proposition 2.11 invokes its cited unipotent selector.)

**Checks.**

- For L={1}, its envelope at x is {1}, and its one-point Haar probability is ergodic.
- For the upper-unipotent flow on SL₂(R)/SL₂(Z) through the identity coset, its orbit is a closed circle, with its normalized Haar measure.
- A diagonal flow on the same quotient is excluded: recurrence and orbit closure do not provide property D by this proof.
- For H=SL₂(ℝ) and N={1}, U=WN is the upper-unipotent subgroup. Each finite-measure U-invariant partition indicator is fixed by H through Mautner; separate partitions for individual elements would not supply a common U-fixed indicator.
- For a purely unipotent H=N, S and W are trivial, so U=WN=H and property D applies directly.

Prove `singularWedgeUniqueRepresentative`: for compact K⊂G/Γ and compact D⊂V̄(H,U), the points of K with at least two representatives in D form a compact set covered by finitely many smaller-dimensional singular sets. Every compact subset of its complement has a neighborhood Φ of D with at most one representative per point. Properness gives compact lifts C; discreteness of Γ makes C⁻¹C∩Γ finite. For each nonnormalizing γ in that finite set, use the subgroup generated by unipotents in H∩γHγ⁻¹ and its smallest closed finite-volume envelope. Its dimension is strictly smaller than dim H. The arguments carry separate hypotheses `IsCompact K` and `IsCompact D`, as well as D⊆V̄(H,U). The envelope-existence step is an additional input of this assertion. (Source: Shah1994, Proposition 2.26 and proof, pp.26–27; the finite-volume envelope is Theorem 2.4, statement p.18 and proof pp.21–22, using Propositions 2.6, 2.8–2.13.)

**Checks.**

- For H=G, all representatives coincide, so the multiple-representative set is empty for every compact K and compact D.
- For H the upper-unipotent subgroup of SL₂(ℝ), `D={p̄_H}` and K the identity coset, there is one representative and a uniqueness neighborhood exists.
- Empty K or empty D gives an empty multiple-representative set. A noncompact D is outside the statement; compactness of K alone does not provide the finite overlap argument.

Prove `polynomialSingularAvoidance`: let H∈`FiniteVolumeZariskiSubgroup Γ`, U be generated by unipotent flows, compact C⊂N(H,U) avoid `singularHomogeneousSet H U`, ε>0, and d bound the adjoint polynomial degree. There is a neighborhood Ω of π(C) such that every continuous polynomial trajectory θ:ℝ→G of that degree either has a γ∈Γ with `η̄_H(θ(t)γ)=η̄_H(θ(0)γ)` for all t, or satisfies |{t∈[0,T]:π(θ(t))∈Ω}|≤εT for every T>T₀ for some T₀≥0. With a consistent orientation the first alternative is `θ(t)γ∈θ(0)γN_G¹(H)`, and hence `π(θ(ℝ))⊂θ(0)γπ(N_G¹(H))`; its wedge value need not lie in V̄(H,U).

The same target provides neighborhood control: there is a compact D⊂V̄(H,U) containing `η̄_H(C)`, depending on C, ε and d, such that for every relatively compact open neighborhood Φ of D the resulting Ω can be chosen so that the exceptional constant representative `η̄_H(θ(0)γ)` belongs to Φ. Apply the polynomial small-value estimate to the finitely many equations defining V(H,U) and to the wedge norm. The compact D comes from that estimate; unique-representative neighborhoods and maximal excursion intervals give overlap multiplicity at most two. A polynomial bounded on an unbounded excursion in Φ is constant with its value in Φ; otherwise the excursion bounds sum to the small-time estimate.
(Source: Shah1994, Propositions 2.27–2.28 and proofs, pp.27–29; the neighborhood control is retained from the unbounded-excursion step in the proof of 2.28.)
*Needs:* `singularWedgeUniqueRepresentative`, `homogeneousWedgeProperness` and the polynomial small-value estimate.
**Checks.**

- A trajectory on the periodic upper-unipotent circle has a constant representative and takes the exceptional alternative. Its average is the circle Haar probability.
- For G=SL₂(ℝ), Γ=SL₂(ℤ), H=U the upper-unipotent group and C={1}, every Ω around the identity coset contains `g_αΓ` with `g_α=[[1,0],[α,1]]` for some small irrational α. The constant `θ(t)=g_α` spends all its time in Ω and takes the constant-wedge alternative. It has no representative in V̄(H,U): for the first column (a,c) of γ, the lower-left entry of `Ad(g_αγ)E₁₂` is −(αa+c)², whose vanishing contradicts irrationality and det γ=1. The orientation quotient preserves this obstruction.
- A polynomial identically zero has no positive sup norm; the small-value estimate applies to a nonzero defining functional or a positive norm excursion.
- Repeated Γ-wedge representatives on the singular set require the smaller-dimensional exclusion. Countability alone gives no finite compact-overlap cover.

Prove `unipotentSingularOrbitDetection`: fix a one-parameter Ad-unipotent flow `U={u_t}`, H∈`FiniteVolumeZariskiSubgroup Γ`, compact C⊂N(H,U) outside `singularHomogeneousSet H U`, and x=gΓ. Assume there is c>0 such that for every open neighborhood Ω of π(C), `limsup_(T→∞) T⁻¹|{t∈[0,T]:u_t x∈Ω}|≥c`. Then some γ∈Γ satisfies gγ∈N(H,U). Consequently Ux lies in the closed finite-volume orbit gγHΓ/Γ through x.

Use `polynomialSingularAvoidance` for `θ(t)=u_tg` with ε=c/2 and its fixed compact D. Choose decreasing relatively compact neighborhoods `Φ_n` of D whose closures intersect in D. Positive limiting frequency excludes the small-time alternative for each associated `Ω_n`, producing a constant representative `q_n=η̄_H(gγ_n)∈Φ_n`. `homogeneousWedgeProperness` makes the representatives of the fixed point x closed discrete, so only finitely many lie in the compact closure of `Φ_1`. Some q occurs for arbitrarily large n and belongs to D⊂V̄(H,U). The equation `η_H⁻¹(V(H,U))=N(H,U)` now gives U⊂gγHγ⁻¹g⁻¹. Membership in the singular linear space comes from shrinking neighborhoods and this finite representative set.
(Source: Shah1994, Proposition 2.28, proof p.29, and the orbit-detection step in Theorem 2.29, pp.29–30; Proposition 2.24 supplies the wedge equation.)
*Needs:* `polynomialSingularAvoidance` with its neighborhood control, `homogeneousWedgeProperness`, and the wedge equation for N(H,U).
**Checks.**

- On the periodic upper-unipotent circle, neighborhoods of a compact arc of positive Haar length have positive limiting frequency; detection returns the closed circle through x.
- For the irrational `g_α` in the preceding check, the U-orbit cannot have positive limiting frequency in every neighborhood of the identity coset: detection would give the forbidden singular representative. A generic constant polynomial is not the trajectory `t↦u_tg_α`.
- C empty or c=0 cannot give detection. A constant wedge outside V̄(H,U) meets the generic exceptional alternative but supplies no singular-orbit conclusion.

Prove `generalUnipotentNoEscape`: let G be a connected real Lie group, Γ a discrete lattice in G, and u:ℝ→G a continuous one-parameter subgroup with `Ad(u_t)` unipotent for every t. For each x∈G/Γ and ε>0 there is compact K such that `liminf_(T→∞)T⁻¹|{t∈[0,T]:u_t x∈K}|≥1−ε`. Construct the general compact-return estimate: given compact C and ε>0 there is compact K such that every interval of an Ad-unipotent trajectory either avoids C or spends proportion at least 1−ε in K. Choose C to be a compact neighborhood of x; continuity excludes avoidance on (0,T) for every T>0, giving the stronger all-T bound. The trivial flow is allowed. A unipotent matrix flow satisfies the Ad-unipotence hypothesis.
(Source: Shah1994, Theorem 1.12 and its proof, printed pp.8–9, the polynomial-adjoint extension of Dani–Margulis 1993, Theorem 6.1.)
*Needs:* RepresentationTheory/LieGroups Layer 9 for Lie groups, adjoint action and homogeneous quotients; AdelicAlgebraicGroups AA.2 for the lattice/finite-volume quotient interface. The general compact-return estimate is part of this target, independent of Ratner orbit closure and equidistribution.
**Checks.**

- On a compact quotient take K=G/Γ; every occupation proportion is one.
- For `u_t=1` take K={x}; a nonconstant-flow hypothesis is unnecessary.
- The diagonal flow diag(eᵗ,e⁻ᵗ) through the standard lattice in SL₂(ℝ)/SL₂(ℤ) diverges, so its compact occupation proportions tend to zero; its adjoint action is not unipotent.

With these inputs, prove `oneOrbitAverageIdentification` without assuming an orbit-closure theorem. Every cluster point of the averages on the one-point compactification is a probability on G/Γ by no escape, and is U-invariant by the O(1/T) endpoint error. Disintegrate it using measure classification and the countable homogeneous subgroup family. Choose a subgroup of smallest dimension with positive component weight; a compact regular part of that stratum has positive limit weight. Weak convergence gives a positive lower limiting frequency in every neighborhood of that compact regular piece along the convergent subsequence. Apply `unipotentSingularOrbitDetection` with c smaller than its component mass: its shrinking wedge neighborhoods and finite representative set put the original orbit in a closed finite-volume conjugate of that subgroup orbit. The generic constant-wedge alternative alone supplies no singular-space membership. Induct on dimension there. At the terminal dimension the limit is the unique homogeneous Haar probability, so every cluster point agrees and the averages converge. Its full support implies the positive-time orbit closure is exactly that homogeneous orbit. General connected U generated by flows is handled by the finite-dimensional subgroup-enlargement argument; no average over a nonexistent Haar interval on U is assumed.
(Source: Shah1994, Theorem 2.29 and proof, pp.29–30.)
*Needs:* `unipotent_measure_classification_algebraic`, `generalUnipotentNoEscape`, the countable homogeneous subgroup family and `unipotentSingularOrbitDetection`.
**Checks.**

- A periodic upper-unipotent orbit has its own circle Haar probability as every cluster limit.
- For a dense unipotent orbit the homogeneous limit has full quotient support; no smaller singular orbit is inferred from a constant wedge alone.
- Escaped mass on the compactification is excluded by no escape; invariance of a subprobability alone would not identify the probability limit.

4.2.4. Prove `ratner_orbit_closure`: for a connected linear semisimple real Lie group G, a lattice Γ, a connected subgroup U generated by one-parameter unipotent subgroups and x=gΓ, the closure of Ux is Lx for a connected closed subgroup L containing U, with `L∩gΓg^−1` a lattice in L.
The homogeneous orbit has finite invariant volume; equivalently, it supports an L-invariant probability. The subgroup is generated by unipotent flows. A general diagonal orbit does not satisfy this conclusion.
(Source: Morris2015v6, Theorem 20.1.3 and Remarks 20.1.4–20.1.5, printed pp.406–407; connected specialization.)
*Needs:* `unipotent_measure_classification_algebraic`, the generated-subgroup and algebraic-envelope adapters, RepresentationTheory/LieGroups Layer 9, `generalUnipotentNoEscape`, `boundedVolumeSubgroupFiniteness`, `singularWedgeUniqueRepresentative`, `polynomialSingularAvoidance`, `unipotentSingularOrbitDetection`, and `oneOrbitAverageIdentification`. The flow case precedes the generated-subgroup enlargement; it does not use 4.2.6 as an assumed theorem.
**Checks.**

- The orbit closure carries a finite L-invariant measure, not just an unspecified closed set.
- For U trivial, the closure is the single point x, with its Dirac probability and trivial connected L.
- A periodic one-parameter unipotent orbit is already a closed finite-volume homogeneous orbit; its closure need not be the full quotient.

4.2.5. Prove `ratner_measure_classification`: in the preceding homogeneous setting, every ergodic U-invariant probability measure on G/Γ is the unique normalized L-invariant measure on a closed finite-volume orbit Lx for a closed subgroup L containing U.
U is connected and generated by one-parameter unipotent subgroups. Probability, invariance and ergodicity are separate hypotheses.
(Source: Morris2015v6, Theorem 20.3.4, printed p.413.)
*Needs:* `minimal_algebraic_support`, `quasiregular_measure_enlargement`, `maximal_leaf_transversality`, `opposite_leaf_support`, `contracting_subordinate_entropy`, `leaf_entropy_bound_and_equality`, `contracting_leaf_support_reduction`, `unipotent_measure_classification_algebraic`, and the generated-subgroup and algebraic-envelope adapters. Their measurable-partition, disintegration and pointwise-averaging constructions precede this theorem.
**Checks.**

- A convex combination of different homogeneous orbit measures need not be ergodic.
- Replacing probability by an arbitrary infinite invariant measure is outside the statement.
- A Dirac probability at a U-fixed point is homogeneous, with L the trivial group; the theorem includes atomic measures.

4.2.6. Prove `ratner_equidistribution`: for a one-parameter unipotent flow `u_t` and x∈G/Γ, there is a closed finite-volume homogeneous orbit Lx containing `u_t x` and a normalized invariant probability `μ_L` such that `T^−1∫_0^T f(u_t x)dt→∫f dμ_L` for every continuous compactly supported f.
The orbit measure is on the actual orbit closure, not necessarily all of G/Γ. No quantitative rate is inferred.
(Source: Morris2015v6, Definition 20.3.2 and Theorem 20.3.3, printed pp.412–413.)
*Needs:* 4.2.5, `oneOrbitAverageIdentification`, `generalUnipotentNoEscape`, `homogeneousWedgeProperness`, `polynomialSingularAvoidance`, and `unipotentSingularOrbitDetection`. The last proof chain requires the general bounded-volume finiteness, finite-volume-envelope and no-escape inputs named above; it is independent of 4.2.4.
**Checks.**

- A closed periodic unipotent orbit equidistributes on itself, not on the full quotient.
- The limiting measure has mass 1; vague convergence with escaped mass would not satisfy the statement.
- The identity flow has time average f(x) and limiting Dirac probability at x.

### 4.3 Oppenheim and Duke

**Harmonic ternary theta coefficients.** For a real polynomial P in n variables, use Mathlib `MvPolynomial.IsHomogeneous P ℓ` and define `polynomialLaplacian P=Σ_i ∂_i²P`; harmonicity is its vanishing, with Mathlib's polynomial derivatives. Its API is additivity, compatibility with scalar multiplication and evaluation against the analytic Laplacian. This condition is an adapter to `HarmonicOnNhd`, not a second definition of analytic harmonicity. In dimension three define `ternaryShell n` by `Σ_i v_i²=n` in Z³, `ternaryWeightedCoefficient P n` by summing P(v) over that finite shell, and `ternaryHarmonicTheta P τ` by `Σ_v P(v)exp(2πiτΣ_i v_i²)`. The API proves shell finiteness, additivity in P, the coefficient identity, absolute locally uniform convergence, and cancellation for odd homogeneous degree. Normalization to the unit sphere multiplies the coefficient by `n^(−ℓ/2)` for n>0. Prove `fourier_harmonic_gaussian`: in n-dimensional Euclidean space, with P homogeneous harmonic of degree ℓ, and Fourier phase exp(−2πi⟨x,ξ⟩), the transform of P(x)exp(−πt‖x‖²) is `(−i)^ℓ t^(−ℓ−n/2)P(ξ)exp(−π‖ξ‖²/t)`, t>0. Differentiate the Gaussian transform; the harmonicity condition removes the contraction terms. This also constructs the weighted Schwartz function used in Poisson summation. LFunctions §6 / **Hecke’s lemma**, `Grossencharacter.mixedFourier_harmonicFactor_mul_archGaussian`, states the harmonic-monomial coordinate special cases, so the two can be reconciled by complex linearity and the placewise scaling, tensor-product and mixed-space transport supplied there.
(Source: Duke 1988, p.74, weighted spherical harmonics; the Fourier calculation is the harmonic-polynomial specialization of Mathlib's Schwartz/Fourier API and 4.4.6, not a consequence of the unweighted coefficient formula.)
**Checks.**

- The constant polynomial 1 gives coefficient 6 at n=1 and a nonzero constant term. It is excluded from the positive-degree cusp assertion.
- P=X₀ gives coefficient zero on every shell by v↦−v. P=X₀²−X₁² is harmonic but its coefficients also vanish, by coordinate permutation; harmonicity does not imply a nonzero theta series.
- `P=Σ_i X_i⁴−(3/5)(Σ_i X_i²)²` is harmonic of degree four: its two Laplacians are `12Σ_i X_i²` and `20Σ_i X_i²`. Its n=1 coefficient is 12/5, so the coefficient construction must retain the weight.
- `polynomialLaplacian` sends `1` and `X₀` to `0` and `X₀²` to `2`. For `P = 1` at `τ = i` the theta value has real part greater than `1`: the zero vector contributes `1` and every other term is positive.

**Checks for the weighted Fourier transform.**
- In dimension one, P(x)=x and t=1 give −iξ exp(−πξ²); using +i reverses the Fourier phase.
- In dimension two, P(x)=x₀²−x₁² gives −P(ξ)exp(−π‖ξ‖²). It is harmonic, whereas x₀² alone has an additional constant contraction term.
- In dimension zero the degree-zero constant has transform 1, with the canonical measure of its singleton equal to one. For t>0, the constant in dimension n has the scaling `t^(−n/2)`; positive harmonic degree adds `t^(−ℓ)`.

**Finite harmonic decomposition and sphere restrictions.** For n≥1 put `R²=Σ_i X_i²` in the real polynomial ring on ℝⁿ and use `polynomialLaplacian` in any such dimension. Prove `polynomial_fischer_decomposition`: every homogeneous polynomial P of degree m has a unique family of homogeneous harmonic polynomials H_j of degrees m−2j, for 0≤j≤⌊m/2⌋, with `P=Σ_j (R²)^j H_j`. This is a polynomial identity before restriction to a sphere. The decomposition follows by splitting degree-m polynomials into the harmonic kernel and R² times degree-(m−2) polynomials, then induction. In dimension one it follows directly from the monomials: harmonic polynomials have degree at most one. Prove `polynomial_sphere_harmonic_span`: the restriction of every polynomial of total degree m to the unit sphere is a sum of restrictions of homogeneous harmonic polynomials of degrees 0 through m. Split into homogeneous components and apply the finite decomposition; R²=1 on the sphere. Constants are included. Stone–Weierstrass then makes this linear span uniformly dense in the real continuous functions on the sphere; complex tests follow by real and imaginary parts.
(Source: Axler–Bourdon–Ramey, [*Harmonic Function Theory*](https://axler.net/HFT.pdf), second edition, Theorem 5.7, pp.76–77; the polynomial-restriction and Stone–Weierstrass argument in the proof of Theorem 5.12, p.81.)
*Needs:* Mathlib `MvPolynomial.IsHomogeneous`, homogeneous components, polynomial derivatives and Stone–Weierstrass; §4.3 `polynomialLaplacian`.
**Checks.**

- In ℝ³, `X₀²=(X₀²−R²/3)+R²/3`: the first term is harmonic of degree two and the second uses the constant harmonic 1/3. Thus on S² the nonharmonic polynomial X₀² has mean 1/3.
- The product of the degree-one harmonics X₀ and X₀ is not harmonic: its Laplacian is 2. Convergence for individual harmonics therefore passes to this product through the decomposition, rather than through multiplicativity of integration.
- Constants and degree-one polynomials have a single harmonic component. In dimension one X⁴=(X²)²·1 and X⁵=(X²)²·X; the unit sphere is {−1,1}, and its functions are spanned by 1 and X.

**Half-integral cusp forms and the ternary specialization.** Define `HalfIntegralCuspForm k N`, k a positive half-integer and 4|N, on the upper half-plane using the theta multiplier j(γ,τ)=θ(γτ)/θ(τ) for γ∈Γ₀(4), holomorphy, and vanishing at every cusp. Prove theta nonvanishing by its convergent product; the Gaussian Poisson transformation identifies this ratio with the square-root/Kronecker multiplier of Iwaniec §2. A form satisfies `f(γτ)=j(γ,τ)^(2k)f(τ)`. Cusp vanishing is imposed after the appropriate metaplectic lift at each rational cusp, not only at infinity. The API is Fourier coefficients at infinity, all-cusp expansions, linear operations, the Petersson inner product `∫_{Γ₀(N)\H}f conjugate(g)y^k dxdy/y²`, and its positive definiteness. Prove `ternaryHarmonicTheta_cuspidal`: if P is homogeneous harmonic of positive even degree ℓ, its theta series belongs to `HalfIntegralCuspForm (ℓ+3/2) 4` with the standard theta multiplier. Poisson on the three cusp representatives ∞,0,1/2 gives the transformation; the constant terms vanish because P(0)=0 and the Fourier transform remains harmonic of positive degree. Odd degree gives the zero cusp form separately. This owns only the specialization needed here, not general lattice-theta modularity.
(Source: Iwaniec 1987, §2, pp.387–389, multiplier and cusp/Petersson definitions; Duke 1988, p.74, the harmonic theta specialization.)
**Checks.**

- θ³ has weight 3/2 and constant coefficient 1. It is modular but not cuspidal.
- The degree-two difference polynomial produces the zero cusp form of weight 7/2; zero must be admitted by the carrier.
- The degree-four polynomial above produces a nonzero cusp form of weight 11/2, with coefficient 12/5 at n=1. Replacing its weight by 3/2 fails the Gaussian scaling transformation.

**Half-integral coefficient estimate.** Prove `halfIntegralCoefficientBound`: for k=ℓ+1/2≥5/2, level N divisible by four, a cusp form f with Petersson norm one, and positive square-free n, `|a_f(n)|≪_k n^(k/2−2/7)τ(n)(log(2n))²`. Scaling gives the f-dependent version with `n^ε`. The proof inputs are `halfIntegralPeterssonFormula`, the diagonal spectral identity in Iwaniec Lemma 1, p.390, and `averagedHalfIntegralKloostermanEstimate`, Theorem 3, p.399, with the following exact level-average contract. For positive square-free n, 8|N, x≥1, P≥1 and −1<v<1, put `Q_set={pN:P<p≤2P, p prime, p∤2n}` and `K_Q(x)=Σ_(1≤c≤x,Q|c)c^(−1/2)K(n,n;c)exp(2πiv·2n/c)`. There is an absolute constant C such that

```text
Σ_(Q∈Q_set) |K_Q(x)| ≤ C [xP^(−1/2) + xn^(−1/2)
  + (x+n)^(5/8)(x^(1/4)P^(3/8) + n^(1/8)x^(1/8)P^(1/4))]
  · τ(n) · log(nx)².
```

The finite sums are continuous in v and the bound is uniform, so passage to v=−1,0,1 gives the three phases used by the Bessel expansion. At nx=1 the relevant sum is empty because every Q is divisible by eight; the zero logarithm is harmless. If 4|N but 8∤N, regard f at level 2N first and adjust its Petersson normalization by the subgroup index; the original level-four cusp space is not substituted directly into Theorem 3.  Define `thetaMultiplierPhase d` to be 1 for d≡1 mod4 and i for d≡3 mod4, with odd d in its multiplier API. Define `halfIntegralKloosterman ℓ m n c`, c>0 and 4|c in its arithmetic API, by

```text
Σ_(d∈(Z/cZ)*) ε_d^(−(2ℓ+1)) (c/d) exp(2πi(m d^(−1)+nd)/c).
```

Representatives d are the least positive residues, (c/d) is the Jacobi symbol and the inverse is taken in the unit group. Its API includes periodicity in m,n modulo c, period two in ℓ, Chinese-remainder factorization with its multiplier phases, and the Salié evaluation. Define `halfIntegralKloostermanPartialSum` by the finite c-sum `K_Q(x)` above, with x≥0 and Q>0 in its arithmetic API; it is continuous in v. Its API includes empty ranges, changes at a modulus, endpoint-phase limits and the averaged estimate. (Iwaniec equations (2.2)–(2.3), p.389, and (4.1), p.394.)

**Checks.**

- The multiplier phases at d=1,3,5 are 1,i,1. Replacing the inverse exponent by the positive exponent conjugates the c=4 example.
- `K_(ℓ=0)(0,0;4)=1−i`, `K_(ℓ=1)(0,0;4)=1+i`, and `K_(ℓ=0)(1,1;4)=−1+i`.
- `K_4(3)=0`; with ℓ=n=v=0, `K_4(4)=(1−i)/2`. At x=0 every partial sum is zero. Including c=0 would introduce a denominator and is excluded by construction.

 The API includes Chinese-remainder factorization and the Salié evaluation, Lemmas 2–7, pp.390–393; the incomplete-sum estimate is Lemma 8, pp.393–394. The proof of the averaged estimate separates small-factor ranges by (5.2)–(5.3), p.397, from the prime-level averaged Cauchy estimates (6.1)–(6.3), p.398. Level raising to pN, averaging, and splitting the Bessel integral at c=n yields the bound with `P=n^(1/7)`, §8, pp.400–401. These named intermediate targets supply the estimate rather than treating a coefficient bound as a formal consequence of Poisson summation.
(Source: Iwaniec 1987, Theorem 1, p.386, and full proof §§2–8, pp.387–401.)
**Checks.**

- The zero form has zero coefficients and is covered by the scaled version, while the norm-one statement excludes it.
- A scalar multiple multiplies both coefficient and Petersson norm by the scalar's absolute value; a bound independent of f without normalization is false.
- The degree-four ternary series has k=11/2. After sphere normalization the exponent is 3/4−2/7 before division by r₃(n), independently of ℓ.

**The finite coefficient bridge.** Define `signedThreeSquareCount n` in Z as
`6(−1)^(n+1)Σ_(r,s≥1,rs=n)(−1)^(r+s) + 4(−1)^(n+1)Σ_(r,s,t≥1,rs+rt+st=n)(−1)^(r+s+t)`.
All indices may be bounded by n; at n=0 both sums are empty. Its API is the finite bounds, permutation of the three triple indices, and `gauss_signed_three_square_count`: for n>0 it equals the integer cast of `Nat.card (ternaryShell n)`.

**Checks.**

- At n=1 the pair sum is 1 and the triple sum is 0, giving 6.
- At n=2 the two pairs contribute −2 and the triple sum is 0, giving 12.
- At n=3 the pair sum is 2 and the single triple (1,1,1) contributes −1, giving 8.
- At n=7 the signed contributions cancel to zero. At n=0 the function is zero, whereas the shell has one element; positivity is necessary in the theorem.

Prove the coefficient bridge through the following analytic targets, all owned here. `jacobi_product_specialization` identifies `Σ_(z∈Z)(−1)^z q^(z²)` with `∏_(j≥1)(1−q^j)/(1+q^j)`, for |q|<1. Its more general intermediate triple product has parameters 0<|q|<1 and x≠0. Derive it by induction on N in the finite q-binomial theorem, shift the length-2N product to indices −N,…,N−1, normalize its central coefficient, and pass to the limit; geometric product convergence and the quadratic exponent bound justify local uniform convergence on compact subsets of C*. This proves the product, its simple zero locations and its differentiated residues. `kronecker_single_identity` proves the bilateral single-denominator identity by matching these residues and the q-shift equation, with the constant fixed by its Laurent coefficient. `appell_lerch_difference_identity` proves the difference of the two absolutely convergent Appell–Lerch series by the same pole and shift argument; here `m(x,q,z)=j(z;q)^(-1)Σ_(k∈Z)(−1)^k q^(k(k−1)/2)z^k/(1−q^(k−1)xz)`, with poles excluded. These analytic identities are the auxiliary targets, rather than unexplained q-series inputs.

Define `qPochhammer a q=P(a;q)=∏_(j≥0)(1−aq^j)` and `jacobiProduct a q=J(a;q)=P(a;q)P(q/a;q)P(q;q)`. For |q|<1 the product converges; its API includes `qPochhammer_shift`, P(a;q)=(1−a)P(aq;q), and, for a≠0, `jacobiProduct_inversion`, J(a⁻¹;q)=−a⁻¹J(a;q). The shift, triple-product series and simple zeros supply all divisions below. Define `kroneckerSummand q x y z s t=q^(st)y^s z^t/(1−xq^(s+t))` for integer s,t; `kroneckerDoubleKernel` is its sum over s,t≥0 minus its sum over s,t<0. Define `kroneckerCyclicTerm` T and `kroneckerCorrection` C by
```text
T(x,y,z;q) = P(xy;q²)P(q²/(xy);q²)P(q;q)² /
             [P(x;q)P(y;q)P(q/x;q)P(q/y;q)P(q²;q²)]
             · Σ_(k∈Z) (−1)^k q^(k²)(xy)^k/(1+q^(2k)z),
C(x,y,z;q) = 2P(q²;q²)³
             · ∏_(a∈{xy,xz,yz}) P(a;q²)P(q²/a;q²) /
             [∏_(a∈{x,y,z}) P(a;q)P(q/a;q)P(−a;q²)P(−q²/a;q²)].
```
The products indexed by braces retain multiplicity. Their API is exchange of x,y in T, permutation invariance of C, absolute summability of the kernel and bilateral series on compact sets avoiding poles, and meromorphic continuation of the cyclic combination. For 0<|q|<1, |q|<|y|,|z|<1, x≠0, `x∉q^Z`, and `x,y,z∉−q^(2Z)`, prove `kronecker_double_identity`: the kernel equals T(x,y,z;q)+T(x,z,y;q)+T(y,z,x;q)−C(x,y,z;q). The last exclusions ensure that each separately displayed quotient is defined; continuation removes the apparent negative-even-power poles in their combination. (Mortenson2016, Theorem 1.1, pp.2–3, and §§2–5, pp.4–11.)

**Checks.**

- P(0;q)=1, P(a;0)=1−a and P(1;q)=0. The factor at index zero cannot be omitted.
- J(a;0)=1−a for every a; J(1;q)=0, and J(q;q)=0 when 0<|q|<1. These distinguish the q/a factor from a/q.
- At q=0 the factor P(q/q;q) is P(0;0)=1, because 0/0=0, so J(0;0)=1 although ‖0‖<1: the vanishing of J(q;q) needs q≠0.
- At (q,x,y,z)=(1/2,1/3,2/3,3/4), the summand at (s,t)=(0,0),(1,0),(−1,−1) is respectively 3/2,4/5,−3. The negative quadrant is subtracted after this signed denominator evaluation.
- The total kernel definitions at q=0 give respectively 1,3/2,7/2 for (x,y,z)=(0,0,0),(1/3,0,0),(1/3,1/2,1/2). These boundary computations do not extend the theorem's nonzero-q domain.
- At q=0, T(1/3,2/3,3/4), T(1/3,3/4,2/3), T(2/3,3/4,1/3) are 2,27/10,9/2. The distinct values pin the cyclic positions and bilateral zero term.
- At q=0, C(0,0,0), C(0,0,1/2), C(1/3,2/3,3/4) are 2,8/3,27/10. The initial factor two and the negative-argument products both affect these values.

Then prove `kronecker_double_identity` in the annulus |q|<|x|,|y|,|z|<1: express the same-sign triple sum by summing its first geometric series. The resulting double series and the three Appell–Lerch terms plus theta quotient have identical residues at `x=q^k` and `x=−q^(2k)`. The single identity and Appell difference identity cancel their apparent poles. Their entire difference on C* obeys H(q²x)=xq/(yz)H(x). Its Laurent coefficients satisfy `C_k=(yz)^(-k)q^(−k²)C_0`, incompatible with convergence on any annulus unless `C_0=0`; all coefficients vanish. Let x=y=z approach −1 radially from inside the annulus. The three Appell terms each contribute half the cubed theta product and the remaining quotient contributes minus twice that product. Separating the zero-index faces of the triple sum gives the displayed finite signed coefficients. Use locally uniform convergence before extracting a positive coefficient. (Mortenson, *A double-sum Kronecker-type identity*, arXiv:1601.01913v2, Theorem 1.1 and §§2–5, pp.4–11; *A Kronecker-type identity and the representations of a number as a sum of three squares*, arXiv:1702.01627v2, Theorem 1.2, (1.8), and §3, pp.6–7.)

**Binary classes and the unit exceptions.** Binary quadratic forms and their classes are consumed, not restated. Tau Ceti supplies `TauCeti.BinaryQuadraticForm` (the coefficients `(a, b, c)` of `ax² + bxy + cy²`), its `SL(2, ℤ)` action, the positive definite forms of discriminant `−D` as the sub-action `TauCeti.BinaryQuadraticForm.posDef D`, the reduced forms `TauCeti.reducedForms D` (`|b| ≤ a ≤ c`, with `b ≥ 0` on the boundary), finiteness of the class set, and the Hurwitz class number `TauCeti.hurwitzClassNumber D`, which counts the classes with weight `2/|Stab|` (`TauCeti.hurwitzClassNumber_eq_finsum`). For the negative discriminants used here IntegralLattices Layer B supplies the proper classes of primitive forms with their bijection to `Pic` of the order of discriminant `D` (B2), the unit count `w(D) = #𝒪_Dˣ` (B4), and the class number `h(D)` (B5). Below, `H`, `h` and `w` are these.

**Checks.**

- `H(3) = 1/3`, `H(4) = 1/2`, `H(12) = 4/3`, `H(16) = 3/2` (Tau Ceti `hurwitzClassNumber_three`, `_four`, `_twelve`, `_sixteen`): the classes of multiples of `x² + xy + y²` and `x² + y²` carry weights `1/3` and `1/2`.
- `D = −4` has the single primitive class `(1, 0, 1)` with `w = 4`, and `D = −3` the single class `(1, 1, 1)` with `w = 6`.
- `D = −23` has three primitive classes, represented by `(1, 1, 6)`, `(2, 1, 3)` and `(2, −1, 3)`, with `w = 2`; the last two are equivalent under `GL(2, ℤ)` but not under `SL(2, ℤ)`.
- `(1,0,1)`, `(1,1,1)` and `(2,−1,3)` take the values `5, 3, 4` at `(1,2), (1,1), (1,1)`. `(2,0,2)` of discriminant `−16` is not primitive; it lies in `posDef 16` and contributes weight `1/2` to `H(16)`. The quarter turn sends `(a,b,c)` to `(c,−b,a)` in the same `SL(2, ℤ)`-orbit.

Prove `three_square_hurwitz`: for every `n ≥ 1`, `r₃(n) = 12(H(4n) − 2H(n))`, with Tau Ceti's Hurwitz class number; for `n ≡ 1, 2 (mod 4)` this reads `r₃(n) = 12H(4n)`, since `H(n) = 0` there (`TauCeti.hurwitzClassNumber_eq_zero_of_mod_four_eq_one_or_two`). The proof counts the wells of topographs. Use the SL₂(Z) generators to identify classes with oriented topographs; the elementary climbing rule makes each positive topograph have a unique well. At a vertex well its outgoing edges satisfy −D=ef+eg+fg. For odd D the three edges are odd, with no gcd restriction. For even D divide the even edges by two and count every positive triple, including triples with a common divisor and triples that are all odd. These are the unrestricted weighted Hurwitz wells of Theorem 5.2 and Corollary 5.3. In the separate primitive h(D) count of Theorem 5.1, odd-D triples have gcd one; even-D halved triples have gcd one and are not all odd, and edge wells require gcd(a,c)=1. An edge well has b=0 and −D=4ac. Strictly ordered triples give two orientations; two equal edges give one; the all-equal vertex and equal-sided edge give precisely the unit exceptions, with weights 1/3 and 1/2 as in `TauCeti.hurwitzClassNumber_eq_finsum`. Partition the signed coefficient sum of `gauss_signed_three_square_count` by edge equality and parity to obtain the formula. The residue-square computation gives zero at 7 mod8 and reduction by four when 4|n. The square-divisor bridge below gives the primitive representation formulas; for square-free n every vector is primitive. (O'Sullivan, *Topographs for binary quadratic forms and class numbers*, arXiv:2408.14405v3, §§3.3,4.3, Theorems 5.1–5.4 and Lemma 5.5/Theorem 5.6, pp.14–17.)
*Needs:* `gauss_signed_three_square_count`, Tau Ceti `TauCeti.BinaryQuadraticForm.posDef`, `TauCeti.reducedForms` and `TauCeti.hurwitzClassNumber_eq_finsum`.
**Checks.**

- `n = 3`: `12(H(12) − 2H(3)) = 12(4/3 − 2/3) = 8 = r₃(3)`. The imprimitive form `2(x²+xy+y²)` contributes 1/3 to H(12)=4/3.
- `6x²+3xy+9y²` is reduced with discriminant −207 and distinct outgoing edges (3,9,15), of gcd three. Its proper stabilizer has order two, so its Hurwitz weight is one.
- `4x²+2xy+6y²` is reduced with discriminant −92 and edges (2,6,10); the halved triple (1,3,5) is all odd. Its proper stabilizer also has order two and its Hurwitz weight is one.
- `n = 4`: `12(H(16) − 2H(4)) = 12(3/2 − 1) = 6 = r₃(4)`; `n = 7`: `H(28) = 2` (the reduced forms `(1, 0, 7)` and `(2, 2, 4)`) and `H(7) = 1`, so `r₃(7) = 0`.
- At `n = 0`, Zagier's normalisation `H(0) = −1/12` makes the right side `1 = r₃(0)`; the theorem is stated for `n ≥ 1`, where the source proves it.

**Square-divisor bridge to primitive representations.** Define `primitiveTernaryShell n` by restricting `ternaryShell n` to vectors whose coordinate gcd is one. For n>0, prove the square-divisor shell decomposition: `r₃(n)=Σ_(k≥1,k²|n)r₃′(n/k²)`, by dividing each nonzero vector by its positive coordinate gcd. Prove `primitive_three_square_moebius`: `r₃′(n)=Σ_(k≥1,k²|n)μ(k)r₃(n/k²)`. The sums are finite with k≤n. For 4∤n all such k are odd, so the signed pair/triple sums have the same square-divisor decomposition; match their primitive wells with Theorem 5.1, including its even-D parity restriction. If 4|n every representing vector is even, so r₃′(n)=0. The later square-free class-number formula uses r₃′(n)=r₃(n).
(Source: O'Sullivan 2025v3, Lemma 5.5, equations (5.7)–(5.8), and Theorem 5.6, pp.16–17.)
*Needs:* finiteness of the ternary shells, `gauss_signed_three_square_count`, `three_square_hurwitz`, and IntegralLattices B2, B4–B5 for primitive form classes and their units.
**Checks.**

- At n=1 and n=3 every representing vector is primitive, giving r₃′=6 and 8 respectively.
- At n=4, r₃=6 and the k=2 term subtracts r₃(1)=6, giving r₃′=0; at n=12 the same calculation subtracts r₃(3)=8 from r₃(12)=8.
- At n=9 the six vectors (±3,0,0) and their coordinate permutations are imprimitive: r₃(9)=30 and r₃′(9)=24. The positive-n hypothesis excludes the zero vector, whose coordinate gcd is zero.

Finally `quadratic_order_conductor_two` proves h(−4n)=3h(−n) for square-free n>3 with n≡3 mod8. For O of discriminant −n and R=Z+2O, establish the exact sequence O*→(O/2O)*/(Z/2Z)*→Pic(R)→Pic(O)→1 by extending prime-to-two ideals and contracting them, with the kernel represented by principal O-ideals and their residue units. Here O/2O=F₄ and the residue quotient has order three. For n>3 all units are ±1 and have trivial residue, giving the ratio three. At n=3 the extra units map onto F₄*, so h(−12)=h(−3)=1 instead; compute r₃(3)=8 separately. At n=1 the weight 1/2 gives r₃(1)=6. This supplies the exceptional factors 24/w and 48/w in `gauss_three_square_class_number`; `Pic(R)` and `Pic(O)` are those of IntegralLattices Layer B. (O'Sullivan, Lemma 5.7, pp.17–18, for the required conductor specialization; the ideal-kernel argument above is the proof target.)

**The ineffective three-square lower bound.** Define `ternaryFundamentalDiscriminant n` for positive square-free n by −n if n≡3 mod4 and −4n otherwise. Prove `gauss_three_square_class_number`: r₃(n)=24h(d)/w(d) for n≡1,2 mod4; r₃(n)=48h(d)/w(d) for n≡3 mod8; and r₃(n)=0 for n≡7 mod8. Here `h(d)` and `w(d)` are the class number and unit count of IntegralLattices B5 and B4, and the identification of form classes with ideal classes is IntegralLattices B2; derive the formula from `three_square_hurwitz` and the conductor relation, including d=−3,−4. Prove `quadraticClassNumberFormula`: `L(1,χ_d)=2πh(d)/(w(d)√|d|)`. Its analytic input is the degree-two specialization of the positive theta integral and residue formula in the mass analytic targets; the ideal-class regrouping uses the existing number-field ideal class group and unit results.
(Source: O'Sullivan, Theorems 5.1–5.6 and Lemma 5.7, pp.14–18; Mortenson, Theorem 1.2 and §3, pp.6–7, for the counting identity; Siegel 1935, p.83, for the analytic class-number formula.)
Prove `siegelQuadraticLowerBound`: for every ε>0 there is `c_ε>0` such that `L(1,χ_d)≥c_ε|d|^(−ε)` for all fundamental quadratic d. Construct the nonnegative ideal-theta integral for fields of degrees two and four and its pole term (Siegel Hilfssatz 1, p.84). Its zero-term lower bound gives Hilfssatz 2, p.85; the biquadratic Euler factorization is Hilfssatz 3, p.85; partial summation gives `L(1,χ_d)<3log|d|` for |d|>1, Hilfssatz 4, p.86. If arbitrarily small values existed, fix one such discriminant with a real zero σ close to one. Apply the positive-integral lower bound to its biquadratic compositum with each different quadratic field, and bound the other two L-values above. The discriminant inequality |disc(Q(√d,√D))|≤|dD|² gives the lower bound for all sufficiently large D; finitely many smaller values are positive. The selection of the fixed exceptional discriminant is non-effective. Deduce `siegel_three_square_lower_bound` with `r₃(n)≥c_ε n^(1/2−ε)` on the admissible positive square-free sequence.
(Source: Siegel, *Über die Classenzahl quadratischer Zahlkörper*, Acta Arithmetica 1 (1935), pp.83–86, Hilfssätze 1–4 and the concluding argument on p.86.)
**Checks.**

- At n=1,2,3, the discriminants are −4,−8,−3 and the representation counts are 6,12,8; the exceptional unit factors 4 and 6 cannot be replaced by 2.
- At n=7 the count is zero, so no positive lower bound is asserted.
- n=4 is not square-free. The stated class-number formula is not applied to it, although its sphere still has six lattice points.

**Rational ternary restriction.** Prove `irrational_indefinite_ternary_restriction`: for n≥3 and nondegenerate indefinite q on Rⁿ irrational up to scalar, there is a rational n×3 matrix A with injective real linear map such that q∘A is nondegenerate, indefinite and irrational up to scalar. Nondegeneracy and signature are open in the frame, so rational density first gives a regular indefinite rational three-frame (u₁,u₂,u₃), with `q(u_j)≠0`. Suppose every such rational restriction were proportional to a rational form. Fix its scale c and vary u₁ to u₁+tv for any rational v and sufficiently small rational t. The unchanged nonzero value q(u₂) forces the scale of every varied restriction to differ from c by a rational factor. Thus q(u₁+tv)/c is rational at three distinct rational t. Interpolating its quadratic polynomial makes q(v)/c rational. Since v was arbitrary, polarization on rational coordinate vectors makes every coefficient of q/c rational, a contradiction. Clear denominators of A before comparing integer-value sets; q(AZ³)⊂D⁻²q(Zⁿ), and rescaling preserves density. This proof does not assume a prescribed isotropic rational plane exists.
**Checks.**

- For n=3 the identity restriction preserves each of the three hypotheses. For diag(1,1,−√2), its values at e₁ and e₃ rule out rationality up to scalar.
- diag(1,1,−1) is nondegenerate and indefinite, but fails irrationality; multiplying it by √2 still fails irrationality up to scalar.
- A zero form fails nondegeneracy and indefiniteness. A binary form has no injective ternary frame, and a positive-definite form has no indefinite restriction.

**Maximal ternary orthogonal subgroup.** Prove `ternary_orthogonal_maximal_in_sl3`: for a nondegenerate real ternary form of signature (2,1) or (1,2), H=SO(q)⁰ is generated by one-parameter unipotents, and a connected Lie subgroup H≤L≤SL₃(R) is either H or SL₃(R). In isotropic real coordinates, identify H with PSL₂(R) on Sym²(R²). Upper and lower elementary unipotents generate it. Split sl₃ into the q-skew part h and the q-self-adjoint trace-zero part S₀. The latter is the highest-weight-four module: its weights are −4,−2,0,2,4 and adjacent raising/lowering coefficients are nonzero. Import irreducibility of V(4) and Sym² decomposition from RepresentationTheory/LieHighestWeight Layer 0; construct the explicit intertwiner for this q. Therefore any intermediate Lie algebra has quotient either zero or S₀. RepresentationTheory/LieGroups Layer 4 identifies connected subgroups with the resulting Lie algebras. Over R all nondegenerate indefinite ternary forms are conjugate up to sign and scale, so the statement is independent of the chosen isotropic coordinates.
**Checks.**

- For diag(1,1,−1), dim h=3, dim sl₃=8 and dim S₀=5. Adding a nonzero S₀-vector generates the full quotient, rather than a codimension-one intermediate algebra.
- A definite ternary group is compact and fails the unipotent-generation assertion. A degenerate ternary form fails the decomposition, so neither branch includes it.
- In dimension four, SO(2,2) has a different representation decomposition; the dimension-three maximality statement supplies no general-dimensional shortcut.

**Arithmetic obstruction to a closed ternary orbit.** Prove `lattice_orthogonal_rational_form`: if q is nondegenerate indefinite ternary and SO(q)⁰∩SL₃(Z) is a lattice, q is proportional to a rational form. Apply `borel_density_zariski` to identify its real Zariski closure with SO(q). Because every lattice matrix has rational entries, each finite-degree evaluation kernel of its vanishing ideal has a rational basis; scalar extension gives exactly the real evaluation kernel. Thus SO(q) is defined over Q. Its rational Lie algebra defines rational linear equations AᵀB+BA=0 on symmetric matrices B. The real solution space is the one-dimensional invariant-form line of the irreducible Sym² representation (the preceding explicit intertwiner). A rational linear system of real nullity one has a nonzero rational solution, hence q is a real scalar multiple of it.
**Checks.**

- For q=x²+y²−z², its orthogonal arithmetic group has finite covolume by AdelicAlgebraicGroups AA.3; this agrees with rationality. Scaling q by any nonzero real number leaves its orthogonal group unchanged and must not change the conclusion.
- The form x²+y²−√2z² is irrational up to scalar. Its integral orthogonal subgroup therefore cannot be a lattice in SO(q)⁰.
- The one-dimensional invariant-form line is essential: for a trivial matrix group all symmetric matrices are invariant and no particular irrational form can be recovered from rational group data.

Prove `indefinite_quadratic_surjective`: an indefinite real quadratic form assumes every real value by scaling a positive or negative witness, including zero at the origin. Apply 4.2.4 to the H-orbit of the standard lattice. The maximal-subgroup theorem leaves a closed H-orbit or a dense SL₃-orbit; the arithmetic obstruction excludes the closed branch for irrational q. The dense lattice orbit makes HZ³ dense in R³ (approximate a chosen nonzero vector by first columns of determinant-one frames). Since q is H-invariant, continuity and the preceding surjectivity give dense integer values. The rational ternary restriction then proves the statement for n>3.
(Source: Morris, Corollary 20.2.5, pp.410–411, for the Ratner reduction; the explicit rational-restriction, matrix-module and rational-descent arguments above supply the auxiliary calculations that reduction requires. Their library inputs are RepresentationTheory/LieGroups Layers 2 and 4, RepresentationTheory/LieHighestWeight Layer 0, AdelicAlgebraicGroups AA.3 arithmetic finite volume, `borel_density_zariski` and rational Gaussian elimination.)

4.3.1. Prove `oppenheim_values`: for n≥3, a real nondegenerate indefinite quadratic form q on `R^n` that is not proportional to a form with rational coefficients has `q(Z^n)` dense in R.
Nondegeneracy, indefiniteness, dimension≥3 and irrationality up to scalar are all retained.
(Source: Morris2015v6, Corollary 20.2.5 and three-variable proof, printed pp.410–411.)
*Needs:* 4.2.4, `irrational_indefinite_ternary_restriction`, `ternary_orthogonal_maximal_in_sl3`, `lattice_orthogonal_rational_form` and `indefinite_quadratic_surjective`.
**Checks.**

- An integral form has discrete values and is excluded.
- Positive-definite forms do not have values dense in all R.
- The n=2 form x²−(3+2√2)y² shows why dimension≥3 is required.
- `x² + y² − z²` takes every real value, the conclusion of `indefinite_quadratic_surjective`.

4.3.2. Prove `duke_sphere_equidistribution`: as n→∞ through positive square-free integers n not congruent to 7 modulo 8, the normalized counting measure on {v/√n:v∈Z³,‖v‖²=n} converges to normalized rotation-invariant surface measure on S².
The surface probability is Euclidean volume transported to the unit sphere by Mathlib’s polar-coordinate measure and divided by its total mass. The representation set is nonempty on the stated admissible sequence by `siegel_three_square_lower_bound`. No effective constant is claimed: the representation-number lower bound is ineffective.
(Source: Duke 1988, Introduction, printed p.74, before Theorem 1.)
*Needs:* `ternaryHarmonicTheta_cuspidal`, `halfIntegralCoefficientBound`, and `siegel_three_square_lower_bound`. Divide the weighted coefficient by `n^(ℓ/2)r₃(n)`: the remaining exponent is −1/28+2ε, hence negative for ε<1/56. Nonconstant spherical harmonics therefore have mean tending to zero; constants have mean one. Apply `polynomial_sphere_harmonic_span` to pass by linearity to every polynomial restriction. Mathlib Stone–Weierstrass gives uniform density of these restrictions in C(S²). For probability measures μ, `|∫(f−p)dμ|≤‖f−p‖∞`; apply this bound to both the shell measure and surface measure to pass from polynomial tests to every continuous test, giving weak convergence.
**Checks.**

- n≡7 mod8 has no three-square representations and is excluded.
- A measure on primitive representations for nonsquare-free n is a different theorem.
- The test X₀² decomposes into a degree-two harmonic and the constant 1/3, so its limiting mean is 1/3; the probability-measure norm bound controls uniform approximation errors independently of n.

### 4.4 Packing, covering and transference

Define `latticePackingRadius` (4.4.1): for a positive-dimensional full Euclidean lattice L, its packing radius is half the attained shortest nonzero norm. In dimension zero set it to zero.
Full rank and positive dimension are retained; zero dimension has a separate radius-0 convention.
The basic theory includes Half the attained first Euclidean minimum, zero in rank zero; In positive rank it is half the first Euclidean minimum; positive scalar multiplication multiplies the packing radius by that scalar.
(Source: Dutour Sikirić–Schürmann–Vallentin 2009, §1, p.1, where the packing radius of a lattice is half the minimum distance between distinct lattice points.)
*Needs:* Mathlib `ZLattice.covolume`, SuccessiveMinima 1.10 `successiveMin_first_le_iff`.
**Checks.**

- For aZ in R, a>0, the packing radius is a/2.
- For Z² the packing radius is 1/2.
- In dimension zero the packing radius is zero.

Define `latticeCoveringRadius` (4.4.2): for an additive subgroup L of a normed space E, in this section a finite-dimensional Euclidean space, `μ(L)=sup_x inf_{v∈L} ‖x−v‖` with values in `[0,∞]`, through Mathlib's `Metric.infEDist`. For a full lattice it is finite and is the maximum of the continuous periodic distance-to-L function on the compact quotient; dimension zero gives zero.
Finite-dimensional real Euclidean ambient space; L is discrete and spans the ambient space.
The basic theory includes supremum of the distance-to-lattice function; a point in a compact fundamental domain attains the radius; positive scalar multiplication multiplies μ by the same scalar.
(Source: Regev2004, p.2, Definition 2 and Example 1.)
*Needs:* Mathlib `ZLattice.covolume`, `Metric.infEDist`, SuccessiveMinima 1.10 `successiveMin_first_le_iff`.
**Checks.**

- For aZ in R with a>0, μ=a/2.
- For Z², μ=√2/2, larger than its packing radius 1/2.
- In dimension zero μ=0; a non-full-rank subgroup in positive dimension can have infinite ambient covering radius.

4.4.3. Prove `polar_dual_transference_lower`: for a full real Euclidean lattice L and symmetric convex body K with nonempty interior, `λ_i(K,L)·λ_{n+1−i}(K°,L*)≥1` for 1≤i≤n, where K° is the inner-product polar and L* the pairing-integral dual.
Use the same inner-product and intrinsic dimension on both sides. The sharp upper transference and covering bounds require separate source theorems; they are not exported by this elementary lower bound.
(Source: Evertse, *Geometry of numbers*, Theorem 2.20 and the lower-bound half of its proof, printed pp.32–33, for the Euclidean ball. That argument uses only that a nonzero integer pairing of a lattice vector in λ·K and a dual-lattice vector in λ*·K° is at most λλ* in absolute value, which is the definition of the polar; Cauchy–Schwarz is its Euclidean case.)
*Needs:* SuccessiveMinima 1.5 `exists_successiveMin_witnesses`, Tau Ceti `ZLattice.dual` and `ZLattice.covolume_dual` (§0.3.2).
**Checks.**

- For `L=Z^n` and `K=product_i[-a_i,a_i]`, `a_i>0`, the polar is the cross-polytope `sum_i a_i|y_i|<=1`. The ordered minima of K are sorted reciprocals `1/a_i` and those of its polar are sorted `a_i`, so the oppositely indexed products equal one.
- An arbitrary real pairing has no integer ≥1 floor.
- In dimension one, a lattice `aℤ` and the interval `[−b,b]`, a,b>0, have oppositely paired primal and polar minima with product one.

Define `latticeGaussianSum` (4.4.4): for s>0 define `ρ_s(x)=exp(-π||x||²/s²)` and `ρ_s(L+u)=Σ_{x∈L}ρ_s(x+u)`, using the countable sum of real values. For s>0 it is a value of Tau Ceti's coset theta series `ZLattice.thetaCoset` (ThetaSeries 3B): prove `thetaCoset_eq_latticeGaussianSum`, `thetaCoset L u (i/s²) = ρ_s(L+u)`, since `exp(π i (i/s²)‖x+u‖²) = ρ_s(x+u)`; `latticeGaussianSum_translate` is then the descent `ZLattice.thetaCoset_eq_of_sub_mem` of `thetaCoset` to `u + L`.
The basic theory includes the countable Gaussian sum on the lattice subtype; the sum in rank zero is 1; integral shifts preserve the sum; Simultaneous positive scaling of L,u,s preserves the sum.
(Source: Regev2004, Lecture 11, p.2, the definition of `ρ_s` and equations (1)–(2).)
*Needs:* Tau Ceti `ZLattice.thetaCoset` and `ZLattice.thetaCoset_eq_of_sub_mem`.
**Checks.**

- For rank zero the sum is 1.
- For L=aZ and s=a the unshifted sum equals that for Z at s=1.
- For u∈L the shifted sum equals the unshifted sum.
- For L=ℤ⊂ℝ, `1 < latticeGaussianSum L 1 0`: the zero summand is 1 and every nonzero summand is positive.
- For this L, `latticeGaussianSum L 1 (1/2) < latticeGaussianSum L 1 0`: in the Poisson formula the terms with odd dual index acquire sign −1, and their positive Gaussian weights give a strict deficit.
- For this L, `latticeGaussianSum L 1 0 < latticeGaussianSum L 2 0`: increasing the scale strictly increases every nonzero summand. Absolute summability justifies both strict sum comparisons.

4.4.5. Prove that for a full discrete lattice and s>0, the Gaussian and every polynomial-weighted Gaussian are absolutely summable over lattice translates. This is Tau Ceti's `ZLattice.summable_poisson_left` (ThetaSeries 1E) for the Schwartz Gaussian `SchwartzMap.gaussian` at `b = π/s²` (ThetaSeries 1F) and its polynomial multiples.
(Source: Regev2004, Lecture 11, p.2, equations (1)–(2), whose use of the Poisson summation formula needs this summability.)
*Needs:* 4.4.4 `latticeGaussianSum`, Tau Ceti `ZLattice.summable_poisson_left` and `SchwartzMap.gaussian`.

4.4.6. Prove `ρ_s(L+u)=covol(L)^(-1)s^n Σ_{y∈L*}ρ_(1/s)(y) exp(2πi<y,u>)`; in particular `ρ_s(L)=covol(L)^(-1)s^nρ_(1/s)(L*)`. This is Tau Ceti's lattice Poisson summation `SchwartzMap.tsum_eq_tsum_dual_fourier` (ThetaSeries 1A) for the Gaussian `ρ_s`, whose transform under `TauCeti.fourier_cexp_pi_mul_I_mul_norm_sq_mul` at `τ = i/s²` is `s^nρ_(1/s)`; Mathlib's Fourier convention puts the phase e(+⟨y,u⟩) on the dual side, and since the Gaussian is even `SchwartzMap.tsum_eq_tsum_dual_fourier_of_even` gives the same identity with the opposite phase.
(Source: Regev2004, Lecture 11, p.2, equations (1)–(2).)
*Needs:* 4.4.5, Tau Ceti `SchwartzMap.tsum_eq_tsum_dual_fourier`, `SchwartzMap.tsum_eq_tsum_dual_fourier_of_even` and `TauCeti.fourier_cexp_pi_mul_I_mul_norm_sq_mul`.

4.4.7. Prove `gaussian_shift_le`: for every translate u, `ρ_s(L+u)≤ρ_s(L)`.
(Source: Regev2004, Lecture 11 Lemma 5, p.3.)
*Needs:* 4.4.6.
**Checks.**

- For u∈L, translating the summation index gives equality.
- For `L=ℤ⊂ℝ` and u=1/2 the inequality is strict: the positive odd dual terms change sign in Poisson summation.
- In rank zero both sides are one.

4.4.8. Prove `gaussian_scale_le`: for s≥1, `ρ_s(L+u)≤s^nρ_1(L)`.
(Source: Regev2004, Lecture 11 Lemma 6, p.3.)
*Needs:* 4.4.7, 4.4.6.
**Checks.**

- At s=1 this is the shifted-sum bound; equality holds when u∈L.
- In rank zero the factor s⁰ and both sums are one.
- For `L=ℤ⊂ℝ` and s>1, the unshifted sum increases but remains below s times its unit-scale value.

4.4.9. Prove that for n≥1, the sum of `ρ_1` over (L+u) outside the open radius-√n ball is at most `c^nρ_1(L)`, where c=2 exp(-3π/4)<1/4.
(Source: Regev2004, Lecture 11 Lemma 7, p.4.)
*Needs:* 4.4.8.

4.4.10. Prove that for n≥1, if λ₁(L)>√n, put `R=ρ_1(L\{0})`. Then `R≤c^n/(1-c^n)`, with c as in the shifted-tail lemma.
(Source: Regev2004, Lecture 11 Corollary 8, p.5; explicit-constant strengthening.)
*Needs:* 4.4.9.

4.4.11. Prove that for every u, `|ρ_1(L*+u)-covol(L)|≤covol(L)R`, where `R=ρ_1(L\{0})`.
(Source: Regev2004, Lecture 11 Lemma 9, p.5.)
*Needs:* 4.4.6.

4.4.12. Prove that for n≥1, if λ₁(L)>√n, then no translate of L* can avoid the closed √n-ball. The lower estimate 1-R and upper estimate `c^n(1+R)` contradict each other since `c^n<1/3`.
(Source: Regev2004, Lecture 11 Theorem 4, pp.5–6.)
*Needs:* 4.4.10, 4.4.11, 4.4.9.

4.4.13. Prove `euclidean_dual_transference_upper`: for a full rank-n Euclidean lattice L, n≥1, and 1≤i≤n, `λ_i(L)λ_(n+1−i)(L*)≤n`, where L* is defined by integral inner products (Mathlib's `LinearMap.BilinForm.dualSubmodule (innerₗ E) L`) and both bodies are the Euclidean unit ball, the convex body `euclideanUnitBall`. Indexed from zero, the paired index of i is `Fin.rev i`.
The n constant here is Euclidean; it is not asserted for arbitrary polar convex bodies.
(Source: Banaszczyk, *New bounds in some transference theorems in the geometry of numbers*, Theorem 2.1 and proof, printed pp.631–632.)
*Needs:* Tau Ceti `ZLattice.successiveMin`; `shortVectorSpan`, `gaussianCharacteristic`, `gaussian_variable_tail`, `gaussian_characteristic_poisson`, `gaussian_short_spans_contradiction` below, and SuccessiveMinima 1.8 `successiveMin_smul_body` and 1.9 `successiveMin_linearEquiv`: apply the latter to multiplication by c to obtain `λ_i(cL,K)=cλ_i(L,K)`, and the dual lattice identity `(cL)*=c^(−1)L*`. For n≥3, a product greater than n permits a positive rescaling with `λ_i(L)>3√n/4` and `λ_(n+1−i)(L*)>4√n/3`. The dimensions of the two short-vector spans then sum to at most n−1. Their common perpendicular supplies the contradiction below. In dimension one the product is exactly one. In dimension two, a Gauss-reduced basis gives each paired product at most 2/√3: write the second vector as a component of absolute value at most half the first length plus its perpendicular height, and use the reciprocal basis. These are separate low-dimensional proof branches; the n≥3 Gaussian constants are not used there.
**Checks.**

- For aZ in R, the product is one.
- For Zⁿ, each product is one and is at most n.
- For the rectangular lattice spanned by (1,0) and (0,k), k≥3, the minima are (1,k) and the dual minima (1/k,1). The paired products are 1·1 and k·(1/k), both 1, while pairing equal indices gives k·1=k>2: the reversed index is load-bearing.
- For the fixed `hexagonalLattice` generated by (1,0),(1/2,√3/2), both Euclidean minima are one, both reciprocal minima are 2/√3, and its covolume is √3/2. The paired product is 2/√3>1; square-lattice controls alone would miss a false constant one in dimension two. The point (0,1) is not in this lattice. Its API gives discrete/full instances, the displayed basis and reciprocal basis, and these minima/covolume identities, by m²+mn+n²≥1 for nonzero integers (m,n).

**Short-vector spans.** Define `shortVectorSpan L r` as the real span of the lattice vectors with norm strictly less than r. Its API is monotonicity in r, compatibility with positive rescaling, and `shortVectorSpan_dim_lt_minimum`: if `r<λ_i(L)`, its dimension is at most i−1, using the one-based index. Construct a vector of prescribed positive norm perpendicular to two such spans whenever their dimension sum is less than n. This is a linear-algebra dimension argument and uses no discreteness of the sum of the two lattices.
(Source: Banaszczyk, proof of Theorem 2.1, p.631, the subspaces M and N.)
**Checks.**

- For Z in R, threshold 1 gives the zero span; the inequality in the definition is strict.
- For Z in R, threshold 2 gives all of R.
- A nonpositive threshold gives the zero span, also in rank zero.

**Gaussian characteristic function.** Define `gaussianCharacteristic L u` as the Gaussian-weighted cosine sum divided by `ρ_1(L): Σ_(x∈L) exp(−π‖x‖²) cos(2π⟨x,u⟩)/ρ_1(L)`. Absolute summability and `ρ_1(L)≥1` justify this real characteristic function. Its API gives value 1 at zero, invariance under translating u by L*, and `gaussian_characteristic_poisson`: it equals `ρ_1(L*+u)/ρ_1(L*)`. The reciprocal lattice and the inner product are exactly those of 4.4.6.
(Source: Banaszczyk, §1, equation (1.2), p.627, and Theorem 2.1, pp.631–632.)
**Checks.**

- In rank zero the value is 1, since the Gaussian measure has its sole atom at zero.
- For Z in R, the value at 1 equals the value at 0.
- For Z in R, the value at 1/2 is strictly less than 1: the odd lattice points have cosine −1 and positive Gaussian weight.

**Gaussian variable tail.** Prove `gaussian_variable_tail`: for n≥1 and `c≥(2π)^−1/2`, the unshifted Gaussian mass at norm at least c√n is at most `b(c)^nρ_1(L)`, where b(c)=c√(2πe)exp(−πc²). Apply the Gaussian scale bound with scale √(2πc²) and compare each summand on the tail; optimize the resulting exponential factor. In particular `b(3/4)^n<3/20` for n≥3. This is the sharper unshifted bound needed here; 4.4.9 supplies the translated tail at radius √n.
(Source: Banaszczyk, Lemma 1.5(i) and proof, p.630.)
**Checks.**

- At `c=(2π)^(-1/2)`, b(c)=1, giving the nonnegative subseries bound by the whole Gaussian sum.
- At c=3/4 and n≥3 the bound is less than `3ρ₁(L)/20`, the estimate used in the two-span argument.
- The sum includes vectors on the radius-c√n sphere; replacing the closed tail by a strict tail would omit boundary mass.

**Two short spans contradiction.** Prove `gaussian_short_spans_contradiction`: for a full lattice of rank n≥3, if the real spans of its vectors of norm <3√n/4 and of its reciprocal's vectors of norm <4√n/3 have dimension sum <n, there exists u of norm 1/√3 with `gaussianCharacteristic L u`>7/10 and `ρ_1(L*+u)/ρ_1(L*)<2/5`. The first inequality uses that the cosine is 1 on the first span and at least −1 elsewhere. For the second, split L* into the subgroup generated by its short vectors and its complement. Orthogonality factors the first part by exp(−π/3); the complement translated by u has norm at least √n and is bounded by 4.4.9. Check `exp(−π/3)+(2exp(−3π/4))^n<2/5` for n≥3. The Poisson identity equates the two quantities, giving a contradiction. The existence assertion deliberately exposes the incompatible estimates for the subsequent proof by contradiction.
(Source: Banaszczyk, Theorem 2.1, equations (9)–(13) and conclusion, pp.631–632.)

4.4.14. Prove `covering_dual_transference`: for a full rank-n Euclidean lattice L, n≥1, `1/2≤μ(L)λ_1(L*)≤n`. The upper constant n is the uniform estimate proved in Regev’s lecture.
Full rank, positive dimension and the actual Euclidean reciprocal lattice.
(Source: Regev2004, p.2, Claim 3 and Theorem 4.)
*Needs:* 4.4 `latticeCoveringRadius`, 4.4.13 `euclideanUnitBall`, Tau Ceti `ZLattice.successiveMin`, 4.4.3, 4.4.12.
**Checks.**

- For aZ in R the product is 1/2.
- For Zⁿ the product is √n/2.
- For the rectangular lattice spanned by (1,0) and (0,k) the covering radius is √(1+k²)/2, attained at (1/2,k/2). With the first dual minimum 1/k the product is √(1+k²)/(2k), between 1/2 and 2; with the last dual minimum 1 it is √17/2>2 at k=4, so the first dual minimum is the right one.
- An asymptotic 0.1275+o(1) constant from Aggarwal–Stephens-Davidowitz is not a uniform small-rank constant.

### 4.5 Star bodies, critical determinants and Mahler compactness

Define `StarBody` (4.5.1): a star body in a finite-dimensional real normed space V is given by its gauge, a continuous function `p:V→R_{≥0}` with `p(t x)=t p(x)` for t≥0; the body is K={p≤1}, with interior containing {p<1}. Convexity, boundedness and definiteness are not assumed: p may vanish on nonzero vectors, and K may be unbounded. A full discrete lattice L is admissible, `StarBody.admissible`, when every nonzero lattice vector has `p(x)≥1`, so no nonzero lattice point lies in {p<1}. The body is of finite type, `StarBody.IsFiniteType`, when some full discrete lattice is admissible.
Since p is continuous with p(0)=0, the set {p<1} is an open neighbourhood of zero. Mahler's distance functions are moreover even, `p(−x)=p(x)`; evenness is not used by any statement of 4.5. A definite gauge (p(x)=0 only at x=0) gives a bounded body, which is of finite type (4.5.4).
The basic theory includes positive radial scaling `p(tx)=t p(x)`, admissibility as nonzero lattice avoidance of {p<1}, the finite-type predicate, and, when the unit sublevel is convex and bounded, the comparison with `ConvexBody`.
(Source: Mahler 1946, §4, Definitions 3–4, printed pp.156–157; §5, Definitions 5–6, printed p.157.)
**Checks.**

- The Euclidean norm gives a bounded convex star body of finite type.
- p(x,y)=(√|x|+√|y|)² gives a bounded nonconvex star body: (1,0),(0,1) lie in it but their midpoint does not.
- p(x,y)=√|xy| on R² vanishes on both axes and gives an unbounded star body; it is of finite type, since the lattice of a real quadratic order embedded by its two real embeddings has `|xy|=|N(α)|≥1` at nonzero points. The strip p(x,y)=|x| is not of finite type: by Minkowski's theorem every full lattice has nonzero points with |x|<1.

Define `criticalDeterminant` (4.5.2): for a star body K in finite-dimensional Euclidean E (including rank zero), Δ(K) is the infimum of covolumes of admissible full discrete Z-lattices, equivalently those with `p_K(x)≥1` for all nonzero lattice vectors. For a body that is not of finite type the infimum is over the empty set and takes the junk value 0 (Mahler sets Δ(K)=∞). A critical lattice is an admissible full lattice attaining this infimum.
The basic theory includes the infimum over admissible full lattices; Δ(K)≤covolume(L) for each admissible full L; body inclusion K⊂H implies Δ(K)≤Δ(H) when H is of finite type; `Δ(aK)=a^n Δ(K), a>0`, where aK has gauge p/a.
(Source: Mahler 1946, §5, Definitions 5–6, printed p.157; §6, the definition of Δ(K) and Theorems 6–7, printed p.158.)
*Needs:* 4.5.1 `StarBody`, `StarBody.admissible`.
**Checks.**

- For p(x)=|x| on R, Δ=1 and Z is critical.
- For p(x)=|x|/2 on R, Δ=2 and 2Z is critical.
- For the Euclidean rank-zero convention Δ=1, the zero lattice is critical; the positive-dimension positivity proof is not used.

4.5.3. Prove that there is ρ>0 such that the Euclidean open ball B(0,ρ) lies in the strict gauge sublevel p<1.
(Source: Mahler 1946, §6, proof of Theorem 6, printed p.158.)
*Needs:* 4.5.1 `StarBody`.

4.5.4. Prove that every bounded star body, in particular every star body with a definite gauge, is of finite type: scale an orthonormal Z-basis lattice past a bound for its unit sublevel.
(Source: Mahler 1946, §5, Theorem 4, printed p.157.)
*Needs:* 4.5.1 `StarBody`, `StarBody.IsFiniteType`.

4.5.5. Prove that in positive dimension, Δ(K)>0 for every star body of finite type: every admissible lattice has covolume at least the Minkowski threshold for an interior Euclidean ball.
(Source: Mahler 1946, §6, Theorem 6, printed p.158.)
*Needs:* 4.5.2 `criticalDeterminant`, 4.5.3, Mathlib `MeasureTheory.exists_ne_zero_mem_lattice_of_measure_mul_two_pow_lt_measure` and its compact `le` form.

4.5.6. Prove that for a star body of finite type there is a sequence of admissible lattices whose covolumes converge to Δ(K), bounded above by a fixed positive number and with every shortest nonzero vector at least ρ.
(Source: Mahler 1946, §7, proof of Theorem 8, (7.1)–(7.3), printed p.159.)
*Needs:* 4.5.5, 4.5.4, 4.5.3.

4.5.7. Prove that if bases `b_m` converge to an independent basis b and their integer spans are K-admissible, then the integer span of b is admissible.
(Source: Mahler 1946, §7, proof of Theorem 8, printed p.159; the argument uses only continuity of the gauge, so evenness is not needed.)
*Needs:* 4.5.1 `StarBody`, `StarBody.admissible`.

4.5.8. `mahler_compactness` and `mahler_relativelyCompact_iff` are ProbabilisticAndMetricNumberTheory §4.9b `mahler_relativelyCompact_iff`, stated there for every n with the max-norm first minimum; since Euclidean and max-norm first minima differ by at most the factor √n, the criterion is the same for the Euclidean first minimum.

4.5.9. Prove `critical_lattice_exists`: every star body of finite type in finite-dimensional Euclidean space, bounded or not, has a critical full lattice.
(Source: Mahler 1946, §7, Theorem 8 and its complete proof, printed p.159.)
*Needs:* 4.5.6, 4.5.7, ProbabilisticAndMetricNumberTheory §4.9b `mahler_relativelyCompact_iff`.
**Checks.**

- For the Euclidean unit disc in R², the hexagonal lattice of minimal distance 1 is critical, with Δ=√3/2.
- For the unbounded body p(x,y)=√|xy|, the embedded ring of integers of `ℚ(√5)` is critical with Δ=√5, the extremal case of Hurwitz's theorem on indefinite binary forms.
- The strip p(x,y)=|x| has no admissible lattice, so the finite-type hypothesis cannot be dropped.

### 4.6 Siegel’s mean value theorem

4.6.1. Prove `siegel_mean_value`: for n≥2, invariant probability μ on `X_n=SL_n(R)/SL_n(Z)`, and integrable `f:R^n→R`, its lattice transform `Σ_{v∈L\{0}}f(v)` is integrable on `X_n` and its μ-integral equals the Lebesgue integral of f. For nonnegative measurable f the Tonelli version `siegel_mean_value_nonneg` proves measurability of `siegelTransformNonneg` and equality of the nonnegative integrals, permitting infinity.
Zero vectors are excluded; μ has total mass 1 and lattices have covolume 1. n=1 is excluded. Integrability of the lattice transform is a theorem, not an assumption silently imported from integrability of f.
(Source: Siegel, *A mean value theorem in geometry of numbers*, theorem and equation (2), p.341; proof §§4–6, pp.342–346.)
*Needs:* AdelicAlgebraicGroups AA.2 and AA.3, `siegelTransform` below, `siegel_reduction_majorant`, `siegel_primitive_unfolding`, `siegel_dilation_limit`. Prove `siegel_reduction_majorant`: for bounded compactly supported Riemann-integrable f, the transforms `t^nΣ_(v≠0)|f(tv)|`, 0<t≤1, have a common integrable majorant on a reduced fundamental domain (Siegel §4, lemma, pp.343–344). Prove `siegel_dilation_limit` by lattice Riemann sums and dominated convergence. Prove `siegel_primitive_unfolding` using the stabilizer of the first column and the decomposition of every nonzero integer vector as a positive integer times a primitive vector; its scalar factor is ζ(n), finite precisely for n≥2 (Siegel §§5–6, pp.344–346). Unfolding makes the averaged dilated transform independent of t; the dilation limit determines its value. Extend from test functions to nonnegative measurable functions by equality of measures and monotone convergence, and then to L¹ by positive and negative parts. The majorant proves transform integrability; it is not a hypothesis.
**Checks.**

- Including v=0 adds f(0) and changes the formula.
- In dimension one the single lattice Z does not give the Lebesgue mean-value formula.
- The indicator of a Euclidean ball has expected nonzero lattice count equal to the ball volume; no summability hypothesis on the lattice transform is added.

**Lattice transform.** Define `siegelTransform L f` as `Σ_(v∈L\{0})f(v)`. Its API gives additivity when the summands are summable, positivity for nonnegative f, and the measurable quotient descent under integral basis change; the theorem supplies L¹ descent for integrable f on `R^n`.
**Checks.**

- The zero lattice has transform zero, even when f(0)≠0.
- For Z in R and f the indicator of [−1/2,1/2], the transform is zero while the Lebesgue integral is one; this pins the n=1 exclusion.
- For Z and the indicator of [−1,1], the transform is two, excluding the origin.

### 4.7 Lattices from codes

4.7.1. Prove that for a linear code `C⊂F_p^n`, take the Construction A lattice of Completed AlgebraicCodingTheory Layer 6 and identify its unscaled real realization `{x∈Z^n:x mod p∈C}` with covolume `p^{n−dim C}`. The rescaled realization `p^−1/2L` has covolume `p^{n/2−dim C}`; unimodularity/integrality/evenness require the cited roadmap’s exact self-duality and parity hypotheses.
p is prime and C is linear; no code-distance statement alone supplies integral Gram conditions. Construction A itself is owned by Completed AlgebraicCodingTheory layer 6.
(Source: Completed AlgebraicCodingTheory Layer 6, Construction A index and discriminant; real covolume follows from the index and scalar-dilation identities of Layer 0.)
Completed AlgebraicCodingTheory Layer 6 proves the discriminant `m^n/(#C)²` and the duality `P_m(C)^∨ = P_m(C^⊥)`; the statement here is only the real covolume of the unscaled and rescaled realisations.
*Needs:* Mathlib `ZLattice.covolume`, Completed AlgebraicCodingTheory Layer 6.
**Checks.**

- For the zero code, the unscaled lattice is `pZ^n` and has covolume `p^n`.
- For the whole code it is `Z^n` with covolume 1.

### Examples

The binary form `x² − (3+2√2)y²` has no nonzero value in `(−1,1)`, so its values are not dense. To check this, put `a=|x|`, `b=|y|`, `α=1+√2`, `α′=1−√2`. For a nonzero integer pair, `N=a²−2ab−b²` is a nonzero integer and `|x²−α²y²|=|N|(a+αb)/(a−α′b)≥1`. A claim that the value set is discrete is stronger and is not needed. `n ≡ 7 (mod 8)` has no representation as a sum of three squares and is excluded from Duke’s sequence. For `d≥1`, the packing radius of `ℤ^d` is `½` and its covering radius is `√d/2`, so the product of the covering radius with the first minimum of the dual is between `½` and `d`. The zero code gives the lattice `pℤ^n` of covolume `p^n`; the full code gives `ℤ^n`.

### Dependencies

Layers 0, 1 and 3; SieveMethodsAndPrimePatterns §0.11a for 4.1; ProbabilisticAndMetricNumberTheory §4.9a for Howe–Moore and Moore ergodicity, §4.9b for Mahler's criterion and §5.1a for finite-label entropy; RepresentationTheory/LieGroups Layer 2 for the closed-subgroup theorem and the matrix groups; AdelicAlgebraicGroups AA.2 and AA.3 for the invariant measures and finite volume of `SL_n(ℝ)/SL_n(ℤ)`; Completed AlgebraicCodingTheory Layer 6; Mathlib `Metric.infDist`, `Real.Gamma`, the Gaussian integral and the `ZMod` counting API; Mathlib `ProbabilityTheory.poissonMeasure`, `MeasureTheory.Measure.pi` and `ProbabilityTheory.iIndepFun` for the finite Poisson samples of 4.2.

## Layer 5: LLL-reduced bases

This layer develops the Gram–Schmidt coefficients of an ordered real family, the Lenstra–Lenstra–Lovász reduced-basis condition at `δ = 3/4` and `η = 1/2`, the decay bound for orthogonalized lengths, and the first-vector approximation factor `2^{(n−1)/2}`.

### 5.1 Gram–Schmidt coefficients and reduced families

Define `lllCoefficient` (5.1.1): for a real inner-product space and a family b:Fin n→V, set `μ_{ij}=⟨b_i,b*_j⟩/‖b*_j‖²` using the ordered gramSchmidt b. Reduced-basis theorems require linear independence so denominators for relevant j are nonzero; the total function still uses the zero-division convention.
Indices are zero based; the size bound concerns j<i only.
The basic theory includes the Gram–Schmidt inner-product ratio; evaluation equals the stated ratio; off-diagonal coefficient is zero for an orthogonal family; independent input gives a strictly positive squared denominator.
(Source: Lenstra–Lenstra–Lovász 1982, §1, (1.2)–(1.3), physical p.2.)
*Needs:* Mathlib `InnerProductSpace.gramSchmidt`, `InnerProductSpace.gramSchmidt_ne_zero`.
**Checks.**

- For b=((1,0),(1/2,1)) the coefficient μ₁₀ is 1/2.
- For an orthogonal family, off-diagonal reduction coefficients vanish.
- For dependent input `(1,1)` on the real line, `b*_1=0` and `lllCoefficient` at (0,1) is 0 by zero division; the total coefficient alone does not imply reducedness.
- On the real line `(1, 1/2)` has `μ₁₀ = 1/2`, and `(1,1)` is dependent, hence not reduced.

Define `IsLLLReduced` (5.1.2): An LLL-reduced family at δ=3/4 is linearly independent, has `|μ_{ij}|≤1/2` for j<i, and for each adjacent j<i with i=j+1 satisfies `‖b*_i‖²≥(3/4−μ_{ij}²)‖b*_j‖²`. The lattice in 5.1.4 is the integer span of the family.
The equality boundary is accepted. The empty family is reduced by vacuity; positive-rank approximation statements assume n≥1.
The predicate supplies independence, the size inequalities `|μ_{ij}|≤1/2` for j<i, and the adjacent δ=3/4 Lovász inequality.
(Source: Lenstra–Lenstra–Lovász 1982, §1, (1.4)–(1.5), physical pp.2–3.)
*Needs:* 5.1.1 `lllCoefficient`.
**Checks.**

- The standard orthonormal basis is reduced.
- The basis ((2,0),(0,1)) has size coefficients zero but fails the Lovász condition.
- The dependent family ((1,0),(2,0)) is not reduced even when a zero-denominator convention makes some inequalities vacuous.

5.1.3. Prove `lll_gramSchmidt_bound`: for an LLL-reduced family and j<i, `‖b*_j‖²≤2^{i−j}‖b*_i‖²`.
Fin-index differences are ordinary nonnegative integer differences.
(Source: Lenstra–Lenstra–Lovász 1982, Proof of Proposition 1.6, physical p.3.)
*Needs:* 5.1.2 `IsLLLReduced`.
**Checks.**

- For orthonormal input the right-hand side is at least the left-hand side.
- The exponent is an index difference, not the full ambient dimension.
- A reduced planar basis with μ₁₀=1/2 and squared Gram–Schmidt lengths 1 and 1/2 attains the adjacent factor two.

5.1.4. Prove `lll_short_vector_factor`: for n≥1 and an LLL-reduced basis b of a full real Euclidean Z-lattice L, every nonzero x∈L satisfies `‖b₀‖²≤2^{n−1}‖x‖²`. Equivalently b₀ is within factor `2^{(n−1)/2}` of the shortest nonzero vector.
L-membership is in the exact integer span of b, not the real span. This is an approximation bound; it does not assert exact SVP or CVP.
(Source: Lenstra–Lenstra–Lovász 1982, Proposition 1.11 and its proof, physical p.4.)
*Needs:* 5.1.2 `IsLLLReduced`, 5.1.3.
**Checks.**

- For n=1 the factor is 1 and the basis vector is shortest.
- Replacing integer coordinates by real coefficients destroys the lower bound on the last nonzero coefficient.

### Examples

The basis `(1,0), (1/2,1)` has `μ_{10} = 1/2` and is reduced; `(1,0), (0,1)` has `μ_{10} = 0`. The basis `(2,0), (1,1)` fails the Lovász condition at `δ = 3/4`. For a rank-one lattice its basis vector is shortest, with factor `1`.

### Dependencies

Mathlib `InnerProductSpace.gramSchmidt` and `InnerProductSpace.gramSchmidt_ne_zero`.

The reduction algorithm producing an LLL-reduced basis from a basis of an integral lattice is not a target of this roadmap; Layer 5 states properties of reduced bases only. Reducedness here uses `η = 1/2`, which gives the squared-norm factor `2^(n−1)` of 5.1.4 at `δ = 3/4`.

## Layer 6: Hermitian K-theory of exact categories

This layer is Schlichting’s hermitian K-theory of exact categories, built on Tau Ceti’s intrinsic exact structures: a strong duality on a category and on an exact category (6.2), symmetric spaces, Lagrangians, hyperbolic spaces and isotropic reduction (6.2–6.3), the Grothendieck–Witt and Witt groups in degree zero with the forgetful and hyperbolic maps (6.4), the hermitian Q-construction and the Grothendieck–Witt space as a homotopy fibre with its higher groups (6.5), cofinality (6.6), the hermitian cone, suspension, delooping and the nonconnective hermitian spectrum (6.7), formations as the loop-space presentation (6.8), localisation for Dedekind rings with the residue duality line (6.9), the source-scoped periodicity and finite-field comparisons (6.10), and the integral degree-zero and L-theory comparisons (6.11). The number-ring homotopy-limit theorem and the higher integral GW groups are outside this roadmap, as stated in *Scope and ownership*. The ordinary K-theory and categorical homotopy inputs in 6.1 are supplied by GeneralAlgebraicKTheory, against Tau Ceti’s `ExactStructure` and `ExactK0` and Mathlib’s nerve, geometric realisation and homotopy groups. The common-spectrum, coefficient and duality comparisons are the additional targets here. The plus factorization and H-space recognition used in 6.10 come from StableHomotopyKTheory §§3.15, 3.25, 3.28 and 4.14, and the number-field arithmetic duality used in 6.10 from ArithmeticGaloisDuality. No invertibility of `2` is assumed except where a target says so.

### 6.1 Ordinary K-theory and homotopical inputs

The constructions of this layer need Quillen’s Q-construction and K-groups of an exact category, Waldhausen’s S-construction with its delooping, the nonconnective K-theory spectrum obtained by suspension, geometric realisation of nerves, Quillen’s Theorems A and B, and the group completion of a symmetric monoidal groupoid. Use Mathlib and Tau Ceti’s `ExactK0`, `CategoryTheory.nerve` and `SSet.toTop`, and GeneralizedCohomology G2.8’s Γ-space group-completion machine. GeneralAlgebraicKTheory supplies the ordinary Q/S constructions and K-theory on Tau Ceti’s `ExactStructure`. Items 6.1.1–6.1.5 specify their imported interfaces under local aliases; 6.1.6 supplies the groupoid/hermitian adapter, and 6.1.7 the right-projective and common-spectrum transport. Essentially small categories use the supplier's small exact models and model-independence comparisons before realization.

Use `quillenQ E` (6.1.1) as the alias of GeneralAlgebraicKTheory §2.1's Quillen category `Q(E)` for an exact category `E`: the objects are those of `E`, a morphism `X → Y` is an isomorphism class of spans `X ↞ Z ↣ Y` with an admissible deflation on the left and an admissible inflation on the right, and composition is by pullback of the inflation along the deflation, which is again admissible by Tau Ceti’s exact axioms. The supplier's §2.1 proves that two spans represent the same morphism exactly when they are isomorphic over `X` and `Y`, that composition is independent of representatives, the identity and associativity laws, and the normal form of a Q-map as a reversed deflation followed by an inflation. Use the image of a chosen zero object of `E` as the distinguished basepoint of the nerve. It is generally not a categorical zero object of `quillenQ E`. (Source: Quillen, *Higher algebraic K-theory I*, §2, the definition of `QM` and the paragraph following it.) *Needs:* GeneralAlgebraicKTheory §2.1; Tau Ceti `ExactStructure`, GrothendieckEulerForms Layer 0, Mathlib `IsPullback`.
**Checks.**

- The two spans `X ↞ X ≅ Y` and `X ≅ Y ↣ Y` attached to an isomorphism `X ≅ Y` represent the same morphism of `quillenQ E`.
- `Hom(0, X)` is in bijection with the isomorphism classes of admissible inflations `Z ↣ X` (every `Z ↠ 0` is an admissible deflation), so it is a singleton exactly when `X` has no admissible subobject other than `0`; for `X = 0` it is a singleton, and for a nonzero vector space in the split structure it is not.
- In the split exact structure on finite-dimensional vector spaces, every subquotient `X ⊇ A ⊇ B` gives the morphism `A/B → X` and the morphism also retains the chosen identification with the source. Two spans are equal precisely under the equivalence of spans, rather than merely when their quotient objects are abstractly isomorphic.

Use `exactKGroup E n` (6.1.2) as the alias of GeneralAlgebraicKTheory §§2.2–2.6's homotopy group `π_{n+1}(|N(quillenQ E)|, 0)`, using Mathlib’s `CategoryTheory.nerve`, `SSet.toTop` and `HomotopyGroup`, with the supplied degree-zero comparison, the isomorphism `exactKGroup E 0 ≃ ExactK0 E` with Tau Ceti's exact Grothendieck group (§2.4's identification of `π₁(BQ(E), 0)` with `ExactK0 E`, read in degree zero by §2.5; Quillen §2, Theorem 1), the functoriality for exact functors (§2.5) and the finite-product comparison (§2.6). (Source: Quillen, *Higher algebraic K-theory I*, §2, Theorem 1 and the definition of `K_i` following it; §3 for products.) *Needs:* GeneralAlgebraicKTheory §§2.2–2.6; 6.1.1, Tau Ceti `ExactK0`, Mathlib `CategoryTheory.nerve`, `SSet.toTop`, `HomotopyGroup`.
**Checks.**

- `exactKGroup E 0` is generated by the classes `[X]` subject to `[Y] = [X] + [Z]` for every conflation, through the supplied degree-zero comparison with `ExactK0 E`.
- The zero exact category has `exactKGroup 0 n = 0` for every `n`.
- For a field `k`, `exactKGroup (finite-dimensional k-spaces) 0 ≃ ℤ` by dimension.

Use GeneralAlgebraicKTheory §§1.1–1.4 under the aliases `nerveRealization_homotopy` (6.1.3): a natural transformation `F ⇒ G` of functors between small categories induces a homotopy between `|N F|` and `|N G|`; `nerveRealization_contractible_of_initial`: a category with an initial or terminal object has contractible realisation; `quillenTheoremA`: if every comma category `f/Y` is contractible then `|N f|` is a homotopy equivalence; and `quillenTheoremB`: if every base change `Y → Y'` induces a homotopy equivalence `f/Y → f/Y'`, then `|N(f/Y)|` is the homotopy fibre of `|N f|` over `Y`, with the long exact sequence. (Source: Quillen, *Higher algebraic K-theory I*, §1, Theorem A, Theorem B and the corollaries preceding them.) *Needs:* GeneralAlgebraicKTheory §§1.1–1.4; Mathlib `CategoryTheory.nerve`, `SSet.toTop`, `CategoryTheory.Comma`, `ContinuousMap.Homotopy`.
**Checks.**

- Theorem A applied to the identity functor is the identity equivalence.
- A functor with a right adjoint satisfies the hypothesis of Theorem A, since `f/Y` has the terminal object determined by the counit `f(RY)→Y`. For a functor with a left adjoint L, the under-comma category `Y/f` has the initial object `Y→f(LY)` supplied by the unit. The left-adjoint functor from the terminal category to `0<1` selecting 0 has empty `1/f`, while its over-comma categories have the counit terminal objects.
- The projection `E × E' → E` of nerves of exact categories has homotopy fibre `|N E'|` by Theorem B.

6.1.4. Use `waldhausenS E` as the alias of GeneralAlgebraicKTheory §§5.2–5.11's Waldhausen S-construction for an exact category `E` (the simplicial category of filtered objects `0 = X_0 ↣ X_1 ↣ ⋯ ↣ X_n` with chosen admissible quotients `X_j/X_i`). Its supplied theorems give additivity, the comparison `|N(quillenQ E)| ≃ |N(iS_• E)|`, and the identification of `exactKGroup E n` with `π_n` of the K-theory space `Ω|N(iS_• E)|`. Here `iS_n E` is the groupoid of isomorphisms in `S_n E` and the displayed realisation is the diagonal of its bisimplicial nerve. The iterated construction gives the additional delooping `|N(iS_• E)| ≃ Ω|N(iS_• S_• E)|`; this is a different statement from the Q-comparison. (Source: Waldhausen, *Algebraic K-theory of spaces*, §1.3 for `S.`, §1.4 Theorem 1.4.2 for additivity, §1.5 for iterated delooping and §1.9 for the comparison with the Q-construction, printed pp.375–376 (physical pp.57–58).) *Needs:* GeneralAlgebraicKTheory §§5.2–5.11; 6.1.1–6.1.3.
**Checks.**

- `S_0 E` is the trivial category and `S_1 E` is `E`.
- Additivity: the two functors `S_2 E → E` sending a conflation to its outer terms induce, with the total object, a homotopy equivalence `|wS.S_2 E| ≃ |wS.E| × |wS.E|`.
- For finite-dimensional spaces over a field, `|N(QE)|` is connected, while `π₀ Ω|N(iS_• E)|=ℤ`; equating these two spaces would lose a loop. The comparison gives `π₁ |N(QE)|=π₁ |N(iS_• E)|=K₀(E)`.

6.1.5. For an idempotent complete exact category `E`, use GeneralAlgebraicKTheory §§11.5–11.16's Schlichting suspension `SE = CE/E` through the countable envelope `CE` of admissible-inflation sequences, with `Hom((A_i),(B_j))=lim_i colim_j Hom_E(A_i,B_j)` and its induced exact structure. The supplied filtering theorem justifies the exact quotient; flasqueness alone is insufficient. The supplied Eilenberg swindle makes `K(CE)` contractible, and the delooping gives `K(E) → ΩK(SE)` on the idempotent completion. Use `nonconnectiveKSpectrum E` as the alias of its nonconnective spectrum with `π_{−n} = K₀(̃SⁿE)` for `n≥1`, where the tilde denotes idempotent completion. Its degree-zero group is `K₀(̃E)`. (Source: Schlichting2004, Topology 43 (2004), Definition 3.3 and Theorem 3.4; the author’s *Higher Algebraic K-Theory*, §§2.4.3–2.4.6, printed pp.181–183, gives the envelope, quotient, negative-group convention and vanishing statement.) *Needs:* GeneralAlgebraicKTheory §§11.5–11.16; 6.1.4, GrothendieckEulerForms Layer 0.
**Checks.**

- The negative K-groups of a field, and more generally of a regular noetherian ring, vanish.
- `π_0` of the spectrum is `ExactK0 E` for idempotent complete `E`.
- The hermitian cone of 6.7 maps to `CE` by forgetting the duality, and the hyperbolic comparison of 6.7 is a map of spectra.

6.1.6. For a small symmetric monoidal groupoid `M`, adapt its coherent sum, unit and symmetry to GeneralizedCohomology G2.8’s permutative-category nerve/realization input, using its strictification and model-invariance comparison. Let `groupCompletion M` be the resulting supplied Γ-space group completion, with its universal map and Ω-spectrum comparison transported through EnhancedDerivedSheaves E5:spectra-comparison. The adapter is natural under symmetric monoidal functors and independent of strictification through the supplied comparisons. Prove `groupCompletion_pi0` (its `π_0` is the Grothendieck group of the monoid of isomorphism classes) and the group-completion theorem on homology: for the topological monoid model of `|N M|`, require centrality of `π₀ M` in its Pontryagin homology ring and identify `H_*(M)[(π₀M)⁻¹]` with `H_*(ΩBM)`. Orthogonal sum supplies the required commutativity. For a **split exact** category with duality `E`, prove that the group completion of the isometry-class monoid maps isomorphically to `π₀ GW(E)=GW₀(E)` of 6.5, using Schlichting’s stable metabolic cancellation. For arbitrary exact `E`, the metabolic relations of 6.4 are additional relations and this comparison is not asserted. (Source: Segal1974, Topology 13 (1974), §§1–2, Proposition 1.4 and the symmetric-monoidal-category construction of §2, printed pp.296–300; McDuff–Segal, *Homology fibrations and the group-completion theorem*, Invent. Math. 31 (1976), Proposition 1, printed p.279, with the homology-fibration construction of Proposition 2, p.280; Schlichting 2010, Lemma 2.9 and Corollary 2.10, printed pp.111–112.) *Needs:* GeneralizedCohomology G2.8 (Γ-objects, group completion, permutative nerve and Ω-spectrum comparison); EnhancedDerivedSheaves E5:spectra-comparison / `symmetricSpectra_equiv_spectra`; 6.1.3, 6.4 (metabolic relations), Mathlib `CategoryTheory.MonoidalCategory`.
**Checks.**

- For the groupoid of finite sets under disjoint union the `π_0` is `ℤ`.
- The orthogonal sum is associative and commutative up to the coherence isomorphisms of 6.2, and these are what the Γ-space records.
- A groupoid with a single object and trivial automorphism group has contractible group completion.

6.1.7. **Shared ring K-theory models.** Construct `ringKTheoryModels` as the right-projective and common-spectrum adapter to GeneralAlgebraicKTheory §§3.1–3.5, 3.12, 10.10–10.11 and 12.10, for every associative unital ring R, including the zero ring. Apply its left-projective construction to `Rᵐᵒᵖ`, giving the native idempotent complete split exact category `P(R)` above. Transport its ordinary spectra through its §1.7 sequential comparison and §6.1a's `prespectrumToSharedSpectrum`. The supplied nonconnective model is `nonconnectiveKSpectrum (P(R))`; its connective cover is the iterated S-construction with `π_n = exactKGroup (P(R)) n`, n≥0. Compare §6.1.6's Γ-space completion of the isomorphism groupoid of `P(R)` with the supplied split-exact S-model, retaining the projective-class map, direct-sum coherences and the resulting spectrum equivalence.

Transport the supplier's π₀ identification to Tau Ceti's categorical K₀ through its degree-zero comparison with `ExactK0` (GeneralAlgebraicKTheory §2.4) and the split/exact comparison. Compare π₁ with AlgebraicKTheory A2's matrix K₁, sending a projective automorphism u to u⊕id on a finite free complement, and π₂ with A5's stable Steinberg kernel through the supplier's plus/Q model. Retain the specified coefficient, stabilization and positive-size matrix Morita maps. Compare with left projectives over R by dualization and the supplied `K(C^op)≃K(C)`, carrying automorphisms by inverse transpose. These are natural convention comparisons with the supplied ordinary models. The supplied ordinary plus/Q comparison is an input to this adapter; downstream, §6.10's transport of the supplied plus factorization and H-space recognition, and its finite-field calculation, consume it.

Use the supplied Bass model from this same connective spectrum K: `ΛK(R)` is the loop of the cofiber of `K(R[t]) ⨿_(K(R)) K(R[t⁻¹]) → K(R[t,t⁻¹])`. Transport its transition induced by [t], its iterated homotopy colimit and its Bass/Schlichting equivalence, with `∂[t]=[R]`. Prove that this transport preserves the polynomial inclusions, evaluation, Laurent unit, suspension maps and localization boundaries, as well as ring maps, stabilization and Morita. For a Milnor square with at least one surjective leg, identify the low-degree boundary with AlgebraicKTheory A6's `δ([u])=[M(u)]−[Dⁿ]`, where `M(u)={(a,b) | uπ₁(a)=π₂(b)}`. With the same ordered charts, the supplier's patch is defined by `π₁(a)=απ₂(b)`, so use `α=u⁻¹` and transport `δ([u])=∂([u⁻¹])=−∂([u])`. No general higher excision is inferred.

(Source: Weibel, *The K-book*, Chapter IV, Theorem 7.1 and Corollary 7.2, pp.61–62, Definitions 10.1 and 10.4, Theorem 10.2 and Variant 10.4.1, pp.79–80; Chapter V, Theorems 8.2 and 8.4, pp.61–62; Schlichting, [*Negative K-theory of derived categories*](https://webhomes.maths.ed.ac.uk/~v1ranick/papers/schlneg.pdf), §7.1 and §§11.7–11.13, pp.14 and 21–22; Weibel, Chapter III, §5, for the Steinberg/universal-central-extension comparison.)
*Needs:* GeneralAlgebraicKTheory §§1.7, 3.1–3.5, 3.12, 8.4, 10.10–10.11 and 12.10; §§6.1.1–6.1.6 and 6.1a; AlgebraicKTheory A0–A2, A5's matrix/Steinberg constructions and A6; GrothendieckEulerForms Layers 1–2.
**Checks.**

- For a field k the projective line represents 1 in π₀=ℤ, and multiplication by a∈k× maps to a in matrix K₁. The plus space alone is connected and loses the K₀ components.
- `GL₂(F₂)≅S₃` has abelianization ℤ/2, whereas stable matrix K₁(F₂)=0 and π₂=K₂(F₂)=0. The comparisons require stable GL and the stable Steinberg extension.
- For `M₂(k)`, the right module of row vectors corresponds to k under Morita and generates K₀. The free module `M₂(k)` corresponds to k² and represents twice that generator; Morita does not preserve unnormalized free rank.
- For ℤ both nonconnective models have zero negative groups, and the Laurent boundary sends [t] to [ℤ]. For a singular ring the Nil terms are retained; the comparison asserts neither polynomial homotopy invariance nor their vanishing.
- For the zero ring all projective, matrix and spectrum groups vanish; no nontriviality assumption is hidden in the common construction.
- In a fixed ordered Milnor square, `uπ₁(a)=π₂(b)` is equivalent to `π₁(a)=u⁻¹π₂(b)`. Thus u=1 has zero boundary, while inversion negates the boundary; identifying the supplier's parameter with u would lose this sign. Swapping the charts also reverses the boundary.

### 6.1a Stable categories and spectra

**Stable infinity categories.** Use `StableInfinityCategory` as the bundle of a small Mathlib `SSet.Quasicategory` with BordismFormalGroups F6.5's definition of stability (“Coherent model diagrams and stable enhancements”): a zero object, finite limits and colimits, and squares that are pushouts iff they are pullbacks. Consume its mapping Kan complexes and diagram limits, and EnhancedDerivedSheaves E0.4's `stable_fibre_cofibre`, `stable_suspension_loop` and `stable_exact_iff`. Thus exact functors preserve zero and finite colimits, equivalently finite limits. For complex models use E0.6's `dgNerve_shift_cone_comparison` with native triangulated categories and Mathlib's `DerivedCategory`. Construct the adapter `stableMappingSpectrum` in E5:presentability.2's `spectra` from the loop-compatible spaces `Map_C(X,Σ^nY)`, n≥0, with `π_j=Hom_{hC}(Σ^j X,Y)` for every integer j. Its API retains coherent Yoneda composition and functoriality under exact functors, with suspension and fibers/cofibers computed in the supplied stable categories.
(Source: Lurie, *Higher Algebra*, Definition 1.1.1.9, pp.19–20, Proposition 1.1.3.4, p.31, Theorem 1.1.2.14, p.27, and Corollary 1.4.2.23, p.147.)
*Needs:* BordismFormalGroups F6.5 (functor quasicategories, limits and stability); EnhancedDerivedSheaves E0.4, E0.6 and E5:presentability.2 / `stabilization`, `spectra`; Mathlib `SSet.Quasicategory` and `DerivedCategory`.
**Checks.**

- The zero quasicategory is stable, with zero mapping spectra.
- In perfect complexes over Z, the cofiber of multiplication by two on Z[0] is the two-term complex [Z→²Z], quasi-isomorphic to (Z/2)[0]. A quotient in the category of projective modules alone would miss this object.
- Vector spaces viewed as a discrete enriched category are not stable: their categorical suspension is zero, so it cannot be an equivalence on a nonzero object.

**Stable Ind completion.** For a small stable infinity category C, `stableIndCompletion C` is BordismFormalGroups F6.5's Ind(C) in its quotient/Ind sub-lane, with stability, exact fully faithful Yoneda and the filtered-colimit universal property. Its compact objects are Idem(C), using EnhancedDerivedSheaves E5:presentability.1's `indCompactComparison` and E5:abstract.4's `idemCompletion`; they coincide with C when C is idempotent complete. Use the supplier's space-valued presheaves, compact mapping-space comparison and filtered-colimit transport of fibers/cofibers.
For C with a bounded t-structure, construct `stableIndBoundedTStructure`: the accessible t-structure on this supplied Ind(C) whose nonnegative half is generated from C's nonnegative half by filtered colimits and extensions. Extend both truncations, prove agreement on C and compatibility with filtered colimits, and identify the compact kernel of negative truncation with the nonnegative half of Idem(C), carrying the extended t-structure. Prove that the truncation equivalences are strongly generated by those between compact objects, as required by §6.1b's special fibration theorem. The extended t-structure need not be bounded. These are the additional localization and compact-kernel statements used by `stableKHeartComparison`.
(Source: Lurie, *Higher Topos Theory*, Propositions 5.3.5.10–11, printed pp.406–408, Proposition 5.3.5.14, pp.409–410, and Lemma 5.4.2.4, pp.424–425, for compact objects; *Higher Algebra*, Proposition 1.1.3.6, pp.32–33; Barwick, proof of Theorem 6.1 using Theorem 6.2, pp.19–20.)
*Needs:* BordismFormalGroups F6.5 (stable Ind and its universal property); EnhancedDerivedSheaves E0.4 and E0.8, E5:presentability.1 / `indCompactComparison`, and E5:abstract.4 / `idemCompletion`; a bounded t-structure on the small stable C for `stableIndBoundedTStructure`.
**Checks.**

- The Ind completion of the zero stable category is zero.
- Ind(Perf(ℤ)) is the unbounded derived infinity category of ℤ-modules; its compact objects are perfect complexes, and the standard truncations on the bounded perfect objects agree with the original ones. The cone of 2:ℤ→ℤ remains compact.
- The full stable subcategory of Perf(k) with even Euler characteristic contains k⊕k but not k. Its Ind completion has k as a compact retract, so compact objects cannot always be identified with C itself.
- The sum of ℤ[n] over all n≥0 belongs to Ind(Perf(ℤ)) and is unbounded; extending a bounded t-structure does not make all Ind objects bounded.

**Spectra and stable equivalences.** `Spectrum` denotes an object of EnhancedDerivedSheaves E5:presentability.2's `spectra = Sp(Spaces_*)`, with its `stabilization`, `omegaInfinity`, `sigmaInfinity` and `stabilization_stable`. This is the common abstract category, the limit in Cat∞ of the pointed-space loop tower. For the sequential prespectra used by K/GW, with structure maps `ΣX_j→X_(j+1)`, construct `prespectrumToSharedSpectrum`: spectrification into this supplied `spectra`, inducing an equivalence from the localization at stable equivalences. Its homotopy comparison is `spectrumHomotopyGroup`: `π_i` of the image is `colim_j π_(i+j)X_j`, beginning where i+j≥0. Prove detection of equivalences by all integer homotopy groups; `spectrumFiber`, `spectrumCofiber`, suspension by every integer and the long exact sequence are the corresponding operations in the shared category. Use the supplier's sphere and E5:spectra-comparison's Eilenberg–MacLane objects. The localized comparison preserves suspension, fibers/cofibers and mapping spectra; applying it to BC₂-diagrams preserves their coherent actions. The multiplicative targets of §6.10.6 use the common category; their comparison with prespectrum representatives, including products, units and monoidal coherences, is part of §6.10.6. The ordinary K-spectrum of 6.1.5 and hermitian spectrum of 6.7.20 use this realization with their specified structure maps.
(Source: Lurie, *Higher Algebra*, Proposition 1.4.2.24, pp.147–149, Corollary 1.4.2.17, p.146, Definition 1.4.3.1, p.150, and Proposition 1.4.3.6, pp.151–152.)
*Needs:* BordismFormalGroups F6.5 (Spaces and its pointed-space operations); EnhancedDerivedSheaves E5:presentability.2 / `spectra`, `stabilization`, `omegaInfinity`, `sigmaInfinity`, `stabilization_stable`, and E5:spectra-comparison; pointed-space suspension, loop and filtered colimits.
**Checks.**

- HZ has π₀=Z and all other homotopy groups zero.
- ΣHZ has π₁=Z and π₀=0; shifting a spectrum differs from changing a duality index.
- A constant sequence of noncontractible pointed spaces with identity maps is not automatically a spectrum: it lacks the required equivalences to the next loop space.
- The sphere suspension prespectrum realizes the supplier's `sigmaInfinity S⁰`; its multiplication and unit agree in that common category. Equality of its stable homotopy groups alone would not specify either map.

**C₂ actions, fixed points, orbits and Tate spectra.** Use `C2Spectrum` for the supplied category of coherent BC₂-diagrams, transported to the shared spectra by EnhancedDerivedSheaves’ `symmetricSpectra_equiv_spectra` and BordismFormalGroups F6.5’s projective/coherent action comparison. BC₂ is the nerve of the one-object group category; an involution on π₀ alone is insufficient. The names `spectrumHomotopyOrbits`, `spectrumHomotopyFixedPoints`, `spectrumNorm` and `spectrumTate` are the C₂ specializations of BordismFormalGroups F6.5’s finite-group colimit, limit, transfer/norm and norm cofiber. Retain the universal cocone and cone, the actual norm natural transformation, its cofiber triangle, restriction/induction and lax monoidal/module naturality under the comparison. The inherited API gives naturality, restriction of trivial actions, the norm fiber sequence and finite-sum compatibility. Prove here the orbit/fixed/Tate spectral-sequence comparisons with their convergence hypotheses for the K/GW and Eilenberg–MacLane consumers. The algebraic input provides the period-two additive norm and difference maps and their zero-composite identities for the Tate complex. Supplied by ComplexTori Milestone 4 / **Torus-level affine algebra**, `cyclicNormHom`, `oneSubPow`, `Rep.FiniteCyclicGroup.normHomCompSub` and `Rep.FiniteCyclicGroup.subCompNormHom`.
For every additive commutative group A and σ with σ²=id, specialize the supplied period-two comparisons `cyclicNormHom σ 2 = id + σ` and `oneSubPow σ 1 = id − σ`, written `c2Norm` and `c2Difference` here. The supplied short complexes use σ−id; negation changes this to id−σ. Retain both zero-composite laws `(id−σ)∘(id+σ)=0` and `(id+σ)∘(id−σ)=0`, including when A has 2-torsion. Their alternating periodic complex computes the Tate groups of its Eilenberg–MacLane spectrum. This is also the calculation that fixes the sign convention used for skew duality.
(Source: Calmès et al. I, §1.1, Lemmas 1.1.9–10, pp.12–13; II, §4.4 and Corollary 4.4.13, for the compatible norm comparison.)
*Needs:* BordismFormalGroups F6.5, “Local group actions and completion comparisons” (generic coherent finite-group norm/Tate package before chromatic applications); EnhancedDerivedSheaves E5:presentability.2 / `spectra`, and E5:spectra-comparison / `symmetricSpectra_equiv_spectra`, `eilenbergMacLane`; §6.1a `prespectrumToSharedSpectrum`; ComplexTori Milestone 4 for the additive norm/difference maps.
**Checks.**

- For trivial action on Z, norm is multiplication by two and difference is zero; HZ has Tate homotopy Z/2 in even degrees and zero in odd degrees.
- For σ=−1 on Z, norm is zero and difference is multiplication by two. The Tate parity is reversed.
- For trivial action on F₂ both maps are zero; for a Q-vector space the norm splits by 1/2 and the Tate spectrum is zero. Fixed points cannot be replaced by invariants without derived terms at two.
- On an induced spectrum `Ind_1^(C₂) X`, the supplied norm is the identity of X under the orbit/fixed-point identifications and its Tate cofiber is zero. The shared-spectrum comparison preserves this map and triangle.

**Derived two-adic completion.** Use `spectrumTwoCompletion` for GeneralizedCohomology G3.9’s `spectrumDerivedPrimeCompletion` at p=2, transported by EnhancedDerivedSheaves E5:spectra-comparison’s `symmetricSpectra_towerComparison` into the common spectra. It is `lim_(a≥1) cofiber(2^a:X→X)`. The transition from a+1 to a is induced by the square with source map 2 and target map id. Retain the equivalence of coherent towers, all limit projections and the completion unit `X→spectrumTwoCompletion X`; use the supplied universal property, exactness, idempotence and finite-sum compatibility. Let `twoAdicEquivalence` mean a map whose cofiber is killed by this completion. Prove here that this is equivalent to being an equivalence modulo two, for arbitrary spectra: taking the limit of the multiplication fiber sequences identifies the fiber of the completion unit with the mapping spectrum `F(S[1/2],X)`, on which two is invertible, so the unit is an equivalence modulo two. Conversely, if two acts invertibly on a cofiber, all its multiplication cofibers and hence its completion vanish. Use G3.8’s Milnor exact sequence with its actual maps to relate `π_i` of the limit to lim and lim¹ of this tower. Identify completion with the expected completed homotopy groups only with the required boundedness and Mittag–Leffler hypotheses. In the number-ring comparison the spectra are bounded below when the classical connective cover is used, and finite generation supplies the required homotopy-group comparison. Distinguish completion from localization at the odd integers and from inverting two.
(Source: Berrick–Karoubi–Schlichting–Østvær, Theorem 2.2 and Remark 2.3, pp.3–4, with the inverse-limit definition; Calmès et al. III, Theorem 3.1.7, pp.51–52.)
*Needs:* GeneralizedCohomology G3.8–G3.9 / `spectrumDerivedPrimeCompletion`; EnhancedDerivedSheaves E5:presentability.2 / `spectra` and E5:spectra-comparison / `symmetricSpectra_towerComparison`; §6.1a `spectrumCofiber`, `spectrumHomotopyGroup`.
**Checks.**

- The completion of HZ is HZ₂; HZ localized at two has `π₀=Z_(2)`, a different group.
- H(Z/3) completes to zero; H(Z/2) is already complete. For H(Z/2), each multiplication cofiber is `H(Z/2)⊕ΣH(Z/2)`; its transition is id on the first summand and zero on the second. The limit is H(Z/2) with identity completion unit, so replacing the coherent cofiber tower by underived quotients loses its terms.
- A finite wedge commutes with homotopy fixed points. This does not assert that an infinite wedge commutes with a limit over BC₂.
- For every integer j, `0→Σ^jH(Z/3)` is a two-adic equivalence and `0→Σ^jH(Z/2)` is not; the mod-two recognition includes negative homotopy degrees.

### 6.1b K-theory of stable and finite-length categories

**Waldhausen infinity categories.** Define `WaldhausenInfinityCategory` on the quasicategory carrier of 6.1a, with a subcategory of ingressive arrows containing equivalences, a zero object, all arrows out of zero ingressive, and pushouts of ingressives existing and ingressive. Exact functors preserve these data. Define `infinityWaldhausenS` by diagrams on the arrow category of [n]: the diagonal objects are zero, horizontal arrows ingressive and each displayed quotient square a pushout. Its API is face/degeneracy functors, S₀=0, S₁=C, the outer-term/total-object additivity equivalence, and iterated S-delooping. Define `waldhausenInfinityKSpectrum` by the iterated realizations of the cores. On the nerve of an ordinary exact category this recovers 6.1.4; on a stable category every arrow is ingressive and its cofibers are the chosen quotients. Construct the canonical equivalence `K(C^op)≃K(C)` by reversing gap diagrams in the exact infinity-category structure. This is the coherent map used for the K-theory duality action: for K-theory, contravariant perfect duality induces a `C2Spectrum` action through this equivalence, and the bidual coherence proves that it is an actual C₂ action. (Source: Barwick, *On exact ∞-categories and the Theorem of the Heart*, Recollection 1.2 and Definition 1.3, p.4; Definition 3.1, pp.6–7; Corollary 5.16.1, p.19. The S-construction and additivity extend the gap-diagram construction of 6.1.4 to homotopy pushouts.)
*Needs:* BordismFormalGroups F6.5 (functor quasicategories, cores and homotopy pushouts); §6.1a `prespectrumToSharedSpectrum` into the supplier's `spectra` and `C2Spectrum` for the duality action; §6.1.4 for the ordinary exact-category comparison.

**Checks.**

- For the zero category every iterated realization is contractible.
- A two-step filtration 0→X→Y supplies [Y]=[X]+[cofiber(X→Y)] on K₀; in Perf(Z), the cofiber of 2:Z→Z gives [Z/2]=0.
- The nerve of projective Z-modules uses split injections as ingressives; the map 2:Z→Z is not one. In Perf(Z) it is ingressive. Using the first Waldhausen structure for the second category would omit its torsion cofibers.

**Fibration and the heart.** Prove `waldhausenInfinityFibration` for a subcategory wC containing equivalences and satisfying gluing for pushout cubes and enough cofibrations: the inclusions of ingressive weak arrows into weak arrows are realization equivalences for C, its arrow category and its category of ingressive arrows. Then `K(C^w)` is the fiber of `K(C)→|K(B_•(C,wC))|`, where `C^w` consists of objects whose arrow from zero is weak, and `B_m` consists of strings of weak arrows with objectwise ingressives. Prove the special localization form for a compactly generated category with an accessible localization preserving filtered colimits, whose equivalences are strongly generated by the compact equivalences. Its compact kernel supplies the fiber.

For a small stable C with bounded t-structure, prove `stableKHeartComparison`: `K(C^♥)≃K(C)`, with its canonical inclusion map, in connective K-theory. Localize the Ind-category by the negative truncation, identify its compact kernel with the nonnegative half, and show the maximal Waldhausen structure on the negative half has zero K-theory: iterated truncated suspension kills each bounded object, and stabilization preserves K. To compare with the heart, pass to opposites and use the Waldhausen structure on the nonpositive half where ingressives are monomorphisms on π₀. For a weak map f:X→Y, factor it through `fiber(Y→τ_(≤0)cofiber(f))`; this gives functorial deformation retractions for all three enough-cofibrations tests. At every S-level, the truncation adjunction identifies the remaining weak-arrow realization with the maximal negative half, whose K-theory vanishes. The self-duality equivalence then returns the heart comparison. No assertion about arbitrary unbounded t-structures or negative K-groups follows from this theorem. (Source: Barwick, Theorems 6.1, 6.2 and 6.4 and complete proof, pp.19–22.)
*Needs:* BordismFormalGroups F6.5 (stable Ind); EnhancedDerivedSheaves E5:presentability.1 / `indCompactComparison`; §6.1a `stableIndBoundedTStructure` with its compact kernel and strong-generation statement; the preceding Waldhausen construction; BordismFormalGroups F6.5 (functor quasicategories) and EnhancedDerivedSheaves E0.4 / `stable_fibre_cofibre`.

**Checks.**

- For Perf(Z), the bounded t-heart is finitely generated Z-modules. Its resolution comparison identifies K with finite projectives; Z/2 has zero K₀ class there.
- The negative half must have the maximal Waldhausen structure in the vanishing argument; the structure with monomorphisms on π₋₁ instead has the K-theory of C.
- A zero bounded t-heart gives zero connective K; boundedness excludes a nonzero stable category with a degenerate t-structure and zero heart.

**Stable Verdier localization.** For a small stable category B and a full stable subcategory A closed under retracts in B, `stableVerdierQuotient B A` is BordismFormalGroups F6.5's quotient B/A in its quotient/Ind sub-lane. Use its projection, exact-functor universal property, kernel A, and filtered mapping-space formula. The local spelling `stableVerdierMappingSpace` is its filtered formula `Map_(B/A)(x,y)=colim_(y→y′)Map_B(x,y′)`, with cofiber(y→y′) in A: the supplier's roof Z→y, Z∈A, corresponds to y→cofiber(Z→y), and conversely Z=fiber(y→y′). These operations identify the indexing categories and their mapping diagrams. The quotient is not idempotent-completed. Retain here the weak-arrow core comparison by the pushout adjunction and two-out-of-six, and the finite-poset comparison Fun(I,B)/Fun(I,A)≃Fun(I,B/A): finite limits of mapping spaces commute with these filtered colimits, and induction on the height of I lifts its objects.

Prove `stableKVerdierLocalization`: the connective K-spectrum of 6.1b sends A→B→B/A to a fiber sequence in the supplied `spectra`. The core of the quotient is the realization of weak-arrow strings by the mapping-space result. Applying Q preserves this identification, since `Q_k` is a finite-poset diagram category; additivity then identifies the fiber. The map on K₀ is surjective because the projection is essentially surjective on objects. This last fact is needed to obtain a fiber sequence of connective spectra from the fiber sequence of their infinite loop spaces. Idempotent-completing the quotient can add K₀ classes and requires the cofinality theorem separately. (Source: Hebestreit–Lachmann–Steimle, arXiv:2205.06104, §6, Theorem 6.1, Proposition 6.2, Lemma 6.4, Propositions 6.6/6.8 and Theorem 6.9 with their proofs, pp.16–19.)
*Needs:* BordismFormalGroups F6.5 (stable quotient, projection, exact universal property, filtered mapping-space formula and diagram API); EnhancedDerivedSheaves E0.8 (filtered-colimit API); §6.1a `prespectrumToSharedSpectrum`; the Q/S comparison and additivity of §6.1b.

**Checks.**

- A=0 gives B/A=B and identity on K; A=B gives the zero quotient and identity as its fiber map.
- For B=Perf(Z), the subcategory of complexes killed by tensoring with Z[1/2] gives quotient Perf(Z[1/2]); the cone of 2 becomes zero, while the cone of 3 does not.
- A subcategory closed under finite sums but not under retracts cannot be substituted for A: the kernel of localization is its stable retract closure. For a dense inclusion, the missing K₀ classes measure the cofinality correction.

**Additive semisimple decomposition.** For an essentially small abelian category A and a finite-length semisimple object X, prove `finiteSemisimpleIsotypicDecomposition`: X is a finite biproduct of simple isotypic objects, and the multiplicity of a simple s is the dimension of Hom(s,X) as a right End(s)-module, equivalently a left `End(s)^op`-module. Construct the finite-support isotypic decomposition, uniqueness up to isomorphism, its zero and biproduct laws, and transport along additive equivalences. Construct the equivalence from the category of finite sums of s to finite-dimensional left `End(s)^op`-modules by Hom(s,−). Finite length and Schur's lemma prove this directly: maps between nonisomorphic simples vanish, End(s) is a division ring, and finite decompositions reduce Hom to finite matrices.
For each individual isotypic category construct linearity over the center field Z(End(s)) through this module equivalence. PivotalSpherical Layer 3 / **The decomposition API** (decomposition into simples and its multiplicities) with `SimpleClasses` then applies to that category, with finite support; no common center field is imposed on all simples of A.
(Source: Quillen, *Higher algebraic K-theory I*, §5, Theorem 4 and Corollary 1, printed pp.112–113; Mathlib `CategoryTheory.Preadditive.Schur`, `CategoryTheory.isIso_of_hom_simple` and its `DivisionRing (End s)` instance, supply the field-free Schur argument.)
*Needs:* ordinary abelian subquotients, finite length, finite biproducts and Mathlib's simple-object/Schur API; PivotalSpherical Layer 3 only after the center-field linearity adapter.
**Checks.**

- For X=(ℤ/2)²⊕ℤ/3 the two isotypic multiplicities are 2 and 1. This semisimple category has no common field-linear structure: its simple endomorphism fields have characteristics 2 and 3.
- The two-dimensional real rotation simple for C₃ has End(s)=ℂ and multiplicity 1 in itself, although Hom(s,s) has real dimension 2.
- The zero object has empty support; a direct sum of two copies of a simple has multiplicity 2, without assuming End(s) commutative.

**Finite-length K-dévis­sage.** Use `finiteFiltrationKDevissage` as the alias of GeneralAlgebraicKTheory §§4.7–4.8's dévissage theorem: for an essentially small abelian A and a nonempty full replete subcategory B closed under subobjects, quotients and finite sums, with its induced abelian exact structure, a finite B-filtration of every object makes K(B)→K(A) an equivalence. The supplier provides the layer-comma contraction and Quillen A argument. In a finite-length category, take B semisimple. The additional decomposition adapter uses `finiteSemisimpleIsotypicDecomposition` above and applies without a common base field.

As a consumer bridge, identify each isotypic part by Hom from its simple object with finite-dimensional vector spaces over the opposite endomorphism division ring. This proves `K(A)≃⊕_s K(End(s)^op)`, with restriction-of-scalars maps. Combined with the bounded-heart theorem, it gives the ordinary K-input for 6.8a residue dévissage. (Source: Quillen, *Higher algebraic K-theory I*, §5 Theorem 4 and Corollary 1, printed pp.112–113, physical PDF p.15 of the two-page-per-sheet Edinburgh scan.) *Needs:* GeneralAlgebraicKTheory §§4.7–4.8; 6.1.1–6.1.4, the preceding heart comparison and ordinary abelian subquotients.

**Checks.**

- Finite abelian 2-groups have one simple object Z/2; dévissage gives their connective K-theory as K(F₂), not K(Z).
- Objects supported at 2 and 3 give K(F₂)⊕K(F₃); each object has finite support, even when the permitted set of primes is infinite.
- The subcategory of vector spaces of even dimension is not closed under subobjects; it misses the one-dimensional K₀ generator and does not qualify.

### 6.2 Dualities, symmetric spaces and Lagrangians

Construct `ExactCategoryDuality.ofExactFunctor` (6.2.1): on a Tau Ceti `TauCeti.ExactStructure` on a preadditive category E, equip a strong duality D that is additive and sends each conflation X→Y→Z to the reversed dual conflation DZ→DY→DX. The coefficient sign −η gives the skew-symmetric variant when D is additive.
Use the completed intrinsic ExactStructure carrier and conflation-exact functors. No assumption 2 is invertible is required for this classical exact-category construction.
The basic theory includes an additive conflation-exact strong duality on the exact category; Reverse a conflation to its dual conflation; the sign-twisted duality with double dual −η.
(Source: Schlichting2010, Definition 2.1 and Example 2.2, printed p.109; the sign-changed duality `(E, *, −η)`, Remark 4.14, printed p.123.)
*Needs:* Tau Ceti `TauCeti.ExactStructure`, Tau Ceti `TauCeti.ExactStructure.IsConflationExact`, Tau Ceti `TauCeti.ExactStructure.op`, Tau Ceti `TauCeti.ExactStructure.split`, Tau Ceti `Functor.IsInvolutiveDual` and `Functor.dualityEquivalence`, GrothendieckEulerForms Layer 0.
**Checks.**

- Finite projective R-modules with `Hom_R(−,R)` form the split exact example; arbitrary finite modules need not have invertible biduality.
- Over Z the hyperbolic symmetric plane is available without 1/2.
- Changing η to −η changes the symmetry equation and does not identify symmetric and quadratic refinements at 2.
- Over `F₂`, the perfect rank-one pairing `b(x,y)=xy` satisfies the sign-twisted symmetry equation but has `b(1,1)=1`; it is not alternating.
- The duality reverses composition, `D((f ≫ g)ᵒᵖ) = D(gᵒᵖ) ≫ D(fᵒᵖ)`, and reverses conflations; `η` is an isomorphism satisfying the triangle identity `D(η_X) η_{DX} = 1`.

Define `SymmetricSpace` (6.2.2): for strong duality (D,η), a symmetric space is (X,φ) with an isomorphism φ:X→DX satisfying `D(φ)η_X=φ`. A form-preserving map f:X→Y satisfies `φ_X=D(f)φ_Y f`; an isometry is such a map whose underlying morphism is an isomorphism.
Nondegeneracy is an isomorphism, not merely a separating form over a ring. For finite projective modules with ordinary linear duality over a commutative ring with `2` invertible, sign-twisted symmetric spaces are precisely perfect alternating, hence symplectic, forms: skew symmetry gives `2b(x,x)=0`. Over a general commutative ring, symplectic spaces require the separate condition `b(x,x)=0` for every x; a quadratic refinement is additional data at dyadic coefficients.
The basic theory includes Object, pairing isomorphism and typed symmetry equation; the actual map X≅DX; form-preservation is the displayed categorical equation; identity preserves a symmetric space; the composite of form-preserving maps preserves the forms.
(Source: Schlichting2010, Definition 2.4, printed p.110, and Definition 3.1, printed p.113, for maps of symmetric forms in a category with duality.)
*Needs:* Tau Ceti `Functor.IsInvolutiveDual` and `Functor.dualityEquivalence`.
**Checks.**

- The rank-one pairing xy on Z is nondegenerate; 2xy is separating but not a pairing isomorphism over Z.
- The identity map preserves every symmetric space.
- A noninvertible form-preserving map is not called an isometry.
- For finite-dimensional `ℚ`-spaces with the linear dual, the dual of `ℚ` is one-dimensional, the form `⟨1⟩` pairs `2` and `3` to `6`, and the empty Gram matrix gives the zero space.

Define `SymmetricIsometry` (6.2.3): Isometry classes are the quotient of nondegenerate symmetric spaces by existence of an actual form-preserving categorical isomorphism.
The basic theory includes a categorical isomorphism satisfying the pairing equation; two spaces are related exactly when such an isometry exists; the quotient by that setoid; its generator identifies precisely isometric spaces.
(Source: Schlichting2010, §2.2, printed p.111.)
*Needs:* 6.2 `SymmetricSpace`.
**Checks.**

- A rank-one Z pairing xy is not isometric to 2xy, which is not perfect.
- The zero space has a single isometry class.
- Over Q, determinant square class separates ⟨1⟩ from ⟨2⟩.

Construct `orthogonalSum` (6.2.4): Orthogonal sum has carrier X⊕Y and the direct-sum pairing, transported across the additive duality biproduct isomorphism.
The basic theory includes construction of the space on the actual categorical biproduct; its carrier is X.carrier⊕Y.carrier; the canonical biproduct associator preserves the pairing; the biproduct swap is an isometry.
(Source: Schlichting2010, §2.2, printed p.111.)
*Needs:* 6.2 `ExactCategoryDuality.ofExactFunctor`, 6.2 `SymmetricSpace`.
**Checks.**

- The sum of two rank-one unit forms over Z has diagonal Gram matrix (1,1).
- Zero is a unit up to isometry.
- Rank adds and determinant multiplies under the block-diagonal Gram matrix: ⟨2⟩⊥⟨3⟩ has rank 2 and determinant 6.

Construct `negativeSpace` (6.2.5): Negate the pairing isomorphism on the same object; additive duality preserves the symmetry equation.
The basic theory includes negation of the perfect pairing without changing the carrier; the underlying object is unchanged; the pairing hom is the negative of the original hom; Double negation recovers the original pairing.
(Source: Schlichting2010, §2.2, printed p.111.)
*Needs:* 6.2 `ExactCategoryDuality.ofExactFunctor`, 6.2 `SymmetricSpace`.
**Checks.**

- Negating ⟨1⟩ gives ⟨−1⟩ over Q.
- Negation twice recovers the original space.
- Negation preserves the zero space.

Define `ExactLagrangian.ofConflation` (6.2.6): A Lagrangian of (X,φ) is an admissible inflation i:L→X such that L→X→DL, with second map D(i)φ, is a conflation. Thus L is its own orthogonal, in the actual exact structure. A space is metabolic when a Lagrangian exists.
An arbitrary isotropic submodule is not automatically admissible. An exact Lagrangian specifies the quotient and conflation, not only a rank equality.
The basic theory includes a conflation L→X→DL with the displayed second map; D(i)φi=0; an isometry transports the admissible Lagrangian.
(Source: Schlichting2010, Definition 2.5, printed p.110.)
*Needs:* Tau Ceti `TauCeti.ExactStructure.split`, 6.2 `SymmetricSpace`, 6.2 `ExactCategoryDuality.ofExactFunctor`.
**Checks.**

- The first summand of the hyperbolic plane is a Lagrangian.
- 2Z⊂Z is not an admissible summand in the split exact category of projectives.
- An isotropic subobject of too small a rank is not a Lagrangian.
- The summand inclusion `ℤ → ℤ ⊕ ℤ` is an admissible inflation of the split exact structure.

Construct `hyperbolicSpace` (6.2.7): for X in an exact category with duality, H(X) has underlying object X⊕DX and pairing matrix `[[0,1],[η_X,0]]` to DX⊕DDX, with its actual biproduct identifications. The inclusion of X is an admissible Lagrangian.
No division by 2 is used. The exact category’s split biproduct conflation is imported.
The basic theory includes the biproduct with the off-diagonal perfect pairing; the first summand is an admissible Lagrangian; Hyperbolic construction carries sums to orthogonal sums.
(Source: Schlichting2010, After Definition 2.5, printed p.110.)
*Needs:* 6.2 `ExactCategoryDuality.ofExactFunctor`, 6.2 `SymmetricSpace`, 6.2 `ExactLagrangian.ofConflation`.
**Checks.**

- Over Z, H(Z) has Gram [[0,1],[1,0]] and is even unimodular.
- H(0) is the zero symmetric space.
- H(X⊕Y) is isometric to H(X)⊥H(Y).

6.2.8. Prove that for a symmetric space X in an exact category with strong exact duality, the diagonal X into X orthogonally summed with -X is an admissible Lagrangian.
The diagonal Lagrangian proof uses the actual perfect pairing and split exactness of its short sequence.
(Source: Schlichting2010, §2.2 and Lemma 2.8, printed pp.111–112.)
*Needs:* 6.2 `SymmetricSpace`, 6.2 `ExactLagrangian.ofConflation`, 6.2 `negativeSpace`, 6.2 `orthogonalSum`.
**Checks.**

- For a one-dimensional field form <a>, the diagonal line in <a> orthogonal-sum <-a> has zero pairing and is the Lagrangian.

### 6.3 Isotropic reduction

Define `ExactIsotropicSubobject` (6.3.1): Store L→L-perp→X, the quotient L-perp→Q and the two conflations L→L-perp→Q and L-perp→X→DL. The composite L→X is an inflation. The second outgoing map is obtained from the actual pairing and dual inclusion.
The basic theory includes the two actual conflations, inclusion and quotient maps; the composite admissible inclusion L→X; the specified admissible quotient L-perp→Q.
(Source: Schlichting2010, Lemma 2.6, printed pp.110–111.)
*Needs:* 6.2 `ExactCategoryDuality.ofExactFunctor`, 6.2 `SymmetricSpace`.
**Checks.**

- L=0 in a perfect field space gives Q=X.
- A Lagrangian gives Q=0.
- The image 2Z inside the first summand of H(Z) does not qualify in the projective split exact structure.

6.3.2. Prove that in an exact category a map of conflations with isomorphisms on both ends is an isomorphism in the middle.
(Source: Schlichting2010, Lemma 2.6 proof, printed p.111; elementary exact-category comparison.)
*Needs:* 6.2 `ExactCategoryDuality.ofExactFunctor`.

6.3.3. Prove that the restricted pairing on L-perp factors uniquely through the admissible quotient in both variables to a map Q→DQ.
(Source: Schlichting2010, Lemma 2.6 proof, printed p.111.)
*Needs:* 6.3.1 `ExactIsotropicSubobject`, 6.2 `ExactCategoryDuality.ofExactFunctor`.

6.3.4. Prove that the descended quotient pairing satisfies the strong-duality symmetry equation.
(Source: Schlichting2010, Lemma 2.6 proof, printed p.111.)
*Needs:* 6.3.3.

6.3.5. Prove that the descended quotient pairing is an isomorphism.
(Source: Schlichting2010, Lemma 2.6 proof, printed p.111.)
*Needs:* 6.3.3, 6.3.2.

6.3.6. Prove that the graph L-perp→X⊕−Q given by its inclusion and quotient is an admissible Lagrangian.
(Source: Schlichting2010, Lemma 2.6 proof, printed pp.110–111.)
*Needs:* 6.3.5, 6.2 `ExactLagrangian.ofConflation`.

Construct `isotropicReduction` (6.3.7): for an admissible totally isotropic L⊂X with L⊂L⊥ also an inflation, there is a unique nondegenerate symmetric form on L⊥/L pulling back to the restricted form.
Both admissibility conditions are retained. The quotient is the exact-category quotient of the specified conflation.
The basic theory includes the unique induced perfect symmetric quotient form; its pullback is the restricted pairing; an isometry carrying one admissible isotropic subobject to another induces an isometry of their perfect quotient forms.
(Source: Schlichting2010, Lemma 2.6 and complete proof, printed pp.110–111.)
*Needs:* 6.3.1 `ExactIsotropicSubobject`, 6.3.4, 6.3.5.
**Checks.**

- For L=0 the quotient is X and X⊥−X is metabolic.
- For a Lagrangian L the quotient L⊥/L is zero.
- For a nonadmissible inclusion the quotient construction cannot be invoked.

6.3.8. Prove that for the admissible isotropic subobject L and induced perfect quotient form of isotropic-reduction, X orthogonally summed with the negative quotient form is metabolic, with admissible Lagrangian L-perp mapped by inclusion and quotient.
Both admissibility conditions are retained. The quotient is the exact-category quotient of the specified conflation.
(Source: Schlichting2010, Lemma 2.6 and complete proof, printed pp.110–111.)
*Needs:* 6.3.7 `isotropicReduction`, 6.3.6, 6.2 `negativeSpace`, 6.2 `orthogonalSum`.
**Checks.**

- At L=0 the reduction is X and the comparison becomes X orthogonal-sum -X with its diagonal Lagrangian.

### 6.4 Grothendieck–Witt and Witt groups in degree zero

Construct `ExactGW0` (6.4.1): GW₀(E) is the group completion of isometry classes of nondegenerate symmetric spaces modulo [M]=[H(L)] for every metabolic M with an admissible Lagrangian L. Orthogonal sum is addition. This extra relation is essential in a nonsplit exact category.
E is essentially small with its intrinsic exact structure and strong exact duality. Degree-zero field Witt/GW theory is QuadraticFormInvariants Layer 4; this declaration supplies the general exact-category extension and the comparison.
The basic theory includes the presented additive group; the generator class of a symmetric space; orthogonal sum becomes addition; [M]=[H(L)] for an admissible Lagrangian; descent of exactly the additive invariants satisfying the metabolic relation.
(Source: Schlichting2010, §2.2, printed p.111.)
*Needs:* Mathlib `FreeAbelianGroup`, 6.2 `SymmetricSpace`, 6.2 `ExactLagrangian.ofConflation`, 6.2 `hyperbolicSpace`, 6.2 `SymmetricIsometry`, 6.2 `orthogonalSum`.
**Checks.**

- A metabolic space with Lagrangian L has the same GW class as H(L).
- Over a split exact projective category, stable metabolic cancellation yields the usual group completion.
- Over Z the symmetric and quadratic-refined group presentations are not conflated.
- `[H(X) ⊥ H(X)] = 2[H(X)]`, and the zero symmetric space has class `0`.

Construct `ExactW0` (6.4.2): W0(E) is the orthogonal-sum monoid of symmetric-space isometry classes modulo metabolic spaces, equipped with its abelian group structure: the negative form supplies the inverse, as proved by symmetric-diagonal-lagrangian.
The diagonal Lagrangian proof uses the actual perfect pairing and split exactness of its short sequence.
The basic theory includes the metabolic quotient group; the Witt class of a symmetric space; metabolic spaces have zero class; negating the pairing gives the additive inverse; for fields in the owner’s scope, recover its Witt group.
(Source: Schlichting2010, §2.2 and Lemma 2.8, printed pp.111–112.)
Specialised to finite-dimensional signed hermitian spaces over a nonarchimedean local field of odd residue characteristic, this presentation recovers the anisotropic-class Witt group of 2.9.
*Needs:* 6.4 `ExactGW0`, 6.2 `ExactLagrangian.ofConflation`, 6.2 `hyperbolicSpace`, QuadraticFormInvariants Layer 4, 6.2.8.
**Checks.**

- A hyperbolic plane has zero Witt class.
- The inverse of [X,φ] is [X,−φ].
- W=GW is false: over R the hyperbolic plane has nonzero rank in GW but zero Witt class.
- The zero symmetric space has Witt class `0`.

6.4.2a. Prove that over a field `K` with `2` invertible, `ExactW0` of the exact category of finite-dimensional `K`-vector spaces with the dual-space duality is additively isomorphic to the Witt ring of QuadraticFormInvariants Layer 4 via `B ↦ q`, `q(x) = B(x,x)/2`; orthogonal sums and hyperbolic relations agree. This supplies no integral Witt ring or dyadic quadratic-refinement identification.
The field Witt ring is Tau Ceti `WittRing K` with `WittGrothendieckRing K`; the comparison is an additive transport and uses 2.1.1 to match the categorical and quadratic hyperbolic planes.
(Source: QuadraticFormInvariants, Layer 4, Witt and Witt–Grothendieck rings, in its supplier README; Schlichting2010, §2.2, printed p.111, for `W₀`.)
*Needs:* 6.4 `ExactW0`, 2.1.1, QuadraticFormInvariants Layer 4.
**Checks.**

- Over `ℝ` the space `(ℝ, B(x,y) = 2xy)` goes to `q = x²`, the class `⟨1⟩`, which generates `W(ℝ) ≅ ℤ` by signature.
- The hyperbolic space `H(K)` goes to the hyperbolic plane `xy`, whose Witt class is `0`, matching the metabolic relation of `ExactW0`.
- Over `𝔽₃` the spaces `(𝔽₃, 2xy)` and `(𝔽₃, xy)` go to `⟨1⟩` and `⟨2⟩ = ⟨−1⟩`, which differ in `W(𝔽₃)` because `−1` is not a square mod `3`: the factor `1/2` is applied once, consistently.

Construct `grothendieckWittForgetful` (6.4.3): for a small exact category E with strong exact duality, the underlying-object assignment induces the group homomorphism F:GW0(E)->K0(E).
K₀ is the imported exact Grothendieck group. The duality involution can act nontrivially on K₀; multiplication by two is only a specialization when it acts trivially.
The basic theory includes the underlying-object group homomorphism; F([X,phi])=[X]; commutes with exact form functors and their underlying exact functors.
(Source: Schlichting2010, Lemma 2.8 and proof, printed p.112.)
*Needs:* Tau Ceti `TauCeti.ExactK0`, Tau Ceti `TauCeti.ExactK0.of`, Tau Ceti `TauCeti.ExactK0.of_conflation`, Tau Ceti `TauCeti.ExactK0.map`, 6.4 `ExactGW0`, 6.1 `exactKGroup`.
**Checks.**

- F of the zero space is zero.
- Over a field, a nonsingular one-dimensional form has underlying K0 rank one.
- F of a metabolic space with Lagrangian L is [L]+[DL].

Construct `grothendieckWittHyperbolic` (6.4.4): for a small exact category E with strong exact duality, X maps to H(X) and induces a group homomorphism H:K0(E)->GW0(E).
K₀ is the imported exact Grothendieck group. The duality involution can act nontrivially on K₀; multiplication by two is only a specialization when it acts trivially.
The basic theory includes the hyperbolic group homomorphism; H([X])=[H(X)]; commutes with nonsingular exact form functors.
(Source: Schlichting2010, Lemma 2.8 and proof, printed p.112.)
*Needs:* Tau Ceti `TauCeti.ExactK0`, Tau Ceti `TauCeti.ExactK0.map`, 6.4 `ExactGW0`, 6.2 `hyperbolicSpace`, 6.1 `exactKGroup`.
**Checks.**

- H(0)=0.
- Over a field the underlying rank of H of a rank-one class is two.
- For each exact conflation X->Y->Z, H([Y])=H([X])+H([Z]).

6.4.5. Prove that for a small exact category with strong exact duality, K0(E) --H--> GW0(E) -> W0(E) -> 0 is exact.
K₀ is the imported exact Grothendieck group. The duality involution can act nontrivially on K₀; multiplication by two is only a specialization when it acts trivially.
(Source: Schlichting2010, Lemma 2.8 and proof, printed p.112.)
*Needs:* 6.4 `ExactGW0`, 6.4 `ExactW0`, 6.4 `grothendieckWittHyperbolic`.
**Checks.**

- Each hyperbolic class maps to zero in the Witt group.

6.4.6. Prove that the composite of the forgetful and hyperbolic maps is F H=1+D on the exact Grothendieck group: F H([X])=[X]+[DX]. It specializes to multiplication by two only when D acts trivially.
K₀ is the imported exact Grothendieck group. The duality involution can act nontrivially on K₀; multiplication by two is only a specialization when it acts trivially.
(Source: immediate from the hyperbolic space `H(X) = (X ⊕ X*, [[0,1],[η,0]])` of Schlichting2010, §2, printed p.110, whose underlying object is `X ⊕ X*`; Lemma 2.8, printed p.112, gives the hyperbolic map but does not state this composite.)
*Needs:* 6.4 `grothendieckWittForgetful`, 6.4 `grothendieckWittHyperbolic`.
**Checks.**

- Over a field with trivial rank-duality action, F H doubles rank.
- The hyperbolic image maps to zero in W₀.
- For a nontrivial K₀ involution, the equation is 1+D and cannot be simplified without proof.

### 6.5 The hermitian Q-construction and the Grothendieck–Witt space

Define `HermitianQSpan` (6.5.1): A representative X←U→Y has admissible deflation p and inflation i; the square from U to Y and X, with opposite corner DU and maps φY followed by Di and φX followed by Dp, is both cartesian and cocartesian.
The basic theory includes storage of the actual bicartesian square and admissible span legs; the two identity arrows give an identity representative; a middle-object isomorphism commutes with both legs; use of the exact pullback of the next deflation along the previous inflation.
(Source: Schlichting2010, Definition 4.1, printed p.116.)
*Needs:* 6.2 `ExactCategoryDuality.ofExactFunctor`, 6.2 `SymmetricSpace`.
**Checks.**

- The identity representative uses U=X and both identity legs.
- A Lagrangian inclusion represents zero→X.
- An inclusion with a nonzero restricted self-pairing cannot represent zero→X.

6.5.2. Prove that isomorphisms of middle objects respecting both legs give an equivalence relation on hermitian Q representatives.
(Source: Schlichting2010, Definition 4.1, printed p.116.)
*Needs:* 6.5.1 `HermitianQSpan`.

6.5.3. Prove that pullback composition of admissible spans produces another admissible hermitian bicartesian span.
(Source: Schlichting2010, Definition 4.1 and Remark 4.3, printed pp.116–117; source omitted routine diagram verification is made explicit.)
*Needs:* 6.5.1 `HermitianQSpan`, 6.3.7 `isotropicReduction`.

6.5.4. Prove that isomorphic input spans have isomorphic pullback composites, respecting both outer legs.
(Source: Schlichting2010, Definition 4.1, printed p.116; exact pullback comparison.)
*Needs:* 6.5.3.

6.5.5. Prove that composing an identity representative on either side gives an equivalent span.
(Source: Schlichting2010, Definition 4.1, printed p.116.)
*Needs:* 6.5.3.

6.5.6. Prove that the two iterated pullback composites are isomorphic representatives, compatibly with the outer legs.
(Source: Schlichting2010, Definition 4.1, printed p.116.)
*Needs:* 6.5.3.

Construct `HermitianQ` (6.5.7): Qʰ(E) has symmetric spaces as objects. A morphism X→Y is an isomorphism class of spans X←p U→i Y with p an admissible deflation and i an admissible inflation, satisfying the bicartesian pairing square of §6.5.1. Equivalently the restricted pairings match and the map `ker p→ker(D(i)φ_Y)` induced by i is an isomorphism, commuting with their inclusions into Y. Composition is the imported Q pullback composition.
Use the actual pairing square and exact-category quotient data; not every ordinary Q-span lifts.
The basic theory includes the category of hermitian Q-spans; a span with its actual bicartesian pairing condition; forgetting the pairings to the Q-construction; identity is the identity span.
(Source: Schlichting2010, Definition 4.1 and §4.1, printed pp.116–117.)
*Needs:* 6.5.2, 6.5.4, 6.5.5, 6.5.6, 6.1 `quillenQ`.
**Checks.**

- A Lagrangian gives a Qʰ path from zero to its metabolic space.
- The identity span gives the identity morphism.
- A Q-span with incompatible pairing or an induced kernel map that is not an isomorphism is not a hermitian morphism.
- In the split exact category of real Hilbert spaces, let W=ℓ², Y=H(W)⊥ℝ, U=W be the first isotropic summand and X=0. Then ker p=W and `ker(D(i)φ_Y)=W⊕ℝ` are abstractly isomorphic, but the induced inclusion W→W⊕ℝ misses the last summand. This span is not bicartesian.

6.5.8. Prove that forgetting the pairings and bicartesian witness gives a functor Qh(E)→Q(E), preserving the chosen zero-object basepoint and representative composition.
(Source: Schlichting2010, Definition 4.1 and Definition 4.4, printed pp.116–117.)
*Needs:* 6.5.7 `HermitianQ`, 6.1 `quillenQ`.

6.5.9. Prove that for the hyperbolic category HE=E×E-op with exchange duality, Qh(HE) is equivalent to Q(E), and its GW fibre space is equivalent to K(E).
(Source: Schlichting2010, §3.5, printed p.115, for the hyperbolic category; Remark 4.3, printed p.117, for `Qh(HE) ≃ Q(E)`; Proposition 4.7 and proof, printed p.118, for `GW(HE) ≃ K(E)`, where the forgetful map becomes the diagonal of `|QE|` and its homotopy fibre the loop space.)
*Needs:* 6.5.7 `HermitianQ`, 6.5.8, 6.1 `exactKGroup`.

6.5.10. Construct the realization of the forgetful map: take Mathlib’s `CategoryTheory.nerve` of a small model of Qh(E), apply the supplied geometric realization functor and realize the forgetful natural transformation. The zero symmetric space gives the fibre base point.
(Source: Schlichting2010, Definition 4.4, printed p.117; the realization comparison is 6.1.3.)
*Needs:* Mathlib `CategoryTheory.nerve`, `CategoryTheory.nerveMap`, 6.5.8, 6.1 `nerveRealization`, 6.1 `quillenTheoremA`.

Construct `grothendieckWittSpace` (6.5.11): GW(E) is the pointed homotopy fibre over the zero object of |Qʰ(E)|→|Q(E)|.
Use actual nerve realization, homotopy fibre and homotopy groups from 6.1. No assumption 2 is invertible is needed for Schlichting’s exact-category model.
The basic theory includes the specified pointed homotopy fibre; GW(E)→|QʰE|→|QE| is the defining fibre sequence; nonsingular exact form functors induce pointed maps.
(Source: Schlichting2010, Definition 4.4 and Definition 4.12, printed pp.117–118,122.)
*Needs:* 6.5.10.
**Checks.**

- For the constant map from a point to false in the discrete two-point space, the homotopy fibre over true is empty: there is no path joining the two points.
- The fibre of the identity of the discrete two-point space over false is a singleton.
- The fibre of the constant point-to-false map over false is a singleton; keeping the endpoint is essential.
- The zero symmetric space supplies the distinguished base point; it is not an arbitrary unrecorded form.
- For the hyperbolic category HE, GW(HE)≃K(E).
- A four-periodic shifted-duality statement does not imply `GW_i≅GW_{i+4}`; homotopy degree and duality shift are separate indices.
- The map of fibres induced by identity maps is the identity.

Define `higherGrothendieckWittGroup` (6.5.12): for i≥0, `GW_i(E)=π_i` of the pointed Grothendieck–Witt fibre space; in degree zero use its canonical abelian H-space component group, not a shifted-duality index.
Use actual pointed homotopy groups and orthogonal sum.
The basic theory includes pointed homotopy group of the Grothendieck–Witt fibre; nonsingular exact form functors induce group maps; π0 as a type is equivalent to path components of the fibre. Its canonical abelian H-space law and comparison with exact GW0 are the separate components theorem and group-completion interface of 6.1.6.
(Source: Schlichting2010, printed pp.121–122, Proposition 4.11 and Definition 4.12.)
*Needs:* Mathlib `HomotopyGroup`, `HomotopyGroup.pi0EquivZerothHomotopy`, 6.5.11 `grothendieckWittSpace`.
**Checks.**

- `GW_0` agrees with the exact presentation, including metabolic relations.
- For HE the higher groups agree with ordinary `K_i(E)`.
- For the terminal pointed fibre, each pointed homotopy group is a singleton; this does not use a duality shift or a periodicity hypothesis.

6.5.13. Prove that orthogonal sum of exact form functors induces the sum of their maps on the pointed GW H-space; a natural form isometry gives a homotopy.
(Source: Schlichting2010, §4.2 and Corollary 9.6 proof, printed pp.118,161.)
*Needs:* 6.5.11 `grothendieckWittSpace`, 6.2 `orthogonalSum`, 6.1.6 `groupCompletion`.

6.5.14. Prove that there is a natural additive isomorphism π₀GW(E)≅GW₀(E) with the previously defined metabolic presentation, compatible with forgetful and hyperbolic maps.
Essentially small exact category with strong exact duality; no 1/2 assumption.
(Source: Schlichting2010, Proposition 4.11 and full proof, printed pp.121–122.)
*Needs:* 6.5.11 `grothendieckWittSpace`, 6.4 `ExactGW0`, 6.4 `ExactW0`, 6.1 `exactKGroup`, 6.8.3, 6.8.4.
**Checks.**

- The comparison respects the hyperbolic image of an actual exact object.
- The degree-zero class is the metabolic GW presentation, not just unconstrained free isometry classes.

### 6.6 Cofinality

6.6.1. Define a fully exact inclusion A⊂B of exact categories, a full subcategory closed under extensions whose inclusion preserves and reflects conflations, to be cofinal when every object X of B has a complement T in B with X⊕T isomorphic to an object of A. For exact categories with duality the inclusion is moreover duality preserving, so that A is closed under the duality of B.
(Source: Schlichting2010, §2, printed p.109, for fully exact inclusions, and §5.1, printed p.124, for cofinality.)
*Needs:* Tau Ceti `TauCeti.ExactStructure`, `TauCeti.ExactStructure.IsConflationExact` and `TauCeti.ExactStructure.ReflectsConflations`; Mathlib biproducts; 6.2 `ExactCategoryDuality.ofExactFunctor` for the duality-preserving case.
**Checks.**

- For a ring R, finitely generated free modules inside finitely generated projective modules form a cofinal inclusion: a projective P with P⊕Q≅Rⁿ has the complement Q.
- The zero subcategory of an exact category with a nonzero object X is not cofinal: X⊕T≅0 forces X≅0. It is closed under extensions, so cofinality is the failing condition.
- The identity inclusion B⊂B is cofinal with T=0.
- Over a field k, the even-dimensional spaces inside all finite-dimensional spaces are cofinal, with T=k for odd dimension, although an odd-dimensional space is not itself in A; cofinality does not mean that every object lies in A.

6.6.2. Prove that the two comma-category inclusions in the proof of hermitian cofinality have contractible classifying spaces.
(Source: Schlichting2010, Theorem 5.1 full proof, printed pp.126–127.)
*Needs:* 6.6.1, 6.2 `hyperbolicSpace`, 6.2.8, 6.5.7 `HermitianQ`, 6.1 `quillenTheoremA`.

6.6.3. Prove that for a duality-preserving cofinal fully exact inclusion, |Qh A|→|Qh B|→|H(B,A)| is a homotopy fibration; H(B,A) is the comma category for the relative hyperbolic map K0(B,A)→GW0(B,A).
(Source: Schlichting2010, Theorem 5.1, printed pp.126–127.)
*Needs:* 6.6.2, 6.4 `grothendieckWittHyperbolic`, 6.1 `quillenTheoremA`.

6.6.4. Prove that a duality-preserving cofinal inclusion induces isomorphisms on `GW_i` for i≥1 and a monomorphism on GW0. Surjectivity on GW0 is not asserted.
(Source: Schlichting2010, Corollary 5.2 and full proof, printed pp.127–128.)
*Needs:* 6.6.3, 6.5.11 `grothendieckWittSpace`, 6.1 `exactKGroup`.

### 6.6a S-filtering exact quotients

Define `SFiltering E A` for an isomorphism-closed, extension-closed full subcategory `A` of the exact category `E`, containing the zero object and carrying the induced exact structure. Its four conditions are these: every map from `A` factors through an admissible subobject in `A`; every map to `A` factors through an admissible quotient in `A`; a deflation `U → A₀` with `A₀ ∈ A` admits an inflation `B → U`, with `B ∈ A`, whose composite to `A₀` is a deflation; and an inflation `A₀ → U` admits a deflation `U → B`, with `B ∈ A`, whose composite from `A₀` is an inflation. The last two composites are admissible in the induced exact structure on `A`, not merely epimorphic or monomorphic. The API exposes `left_factor`, `right_factor`, `lift_deflation`, and `descend_inflation`; prove invariance under exact equivalences and passage to opposites. (Source: Schlichting2010, §8.1, printed p.140.) *Needs:* the intrinsic exact structure and 6.2.

**Checks.**

- The zero subcategory and the whole category satisfy all four conditions; the empty subcategory fails because it omits zero.
- In finitely generated abelian groups, the fully exact subcategory of free groups is not s-filtering. For the admissible injection `2 : ℤ → ℤ`, an admissible quotient of its target which is free has rank zero or one. Rank zero destroys injectivity; rank one is an isomorphism and leaves a nonsplit injection between free groups. Thus the fourth condition fails.
- The finite groups inside finitely generated abelian groups fail `lift_deflation`: Z↠Z/2 has no finite subgroup mapping onto Z/2. Thus an ordinary Serre quotient cannot automatically be justified by this four-condition theorem.

Define `sFilteringWeakGenerator E A` as the union of deflations with kernel in `A` and inflations with cokernel in `A`, witnessed by actual conflations. Define `sFilteringWeakIsomorphisms` as its finite multiplicative closure, including identities. Prove the left and right calculus of fractions, using the two factorisation conditions for Ore squares and the last two conditions for admissible replacements. The API gives the kernel/cokernel constructors, `id_mem`, `comp_mem`, and `op`; no arbitrary map is made a generator by specifying its source and target. (Source: Schlichting §8.2, p.141, for the weak isomorphisms; *Delooping the K-theory of exact categories*, author manuscript dated 1 July 2003, Definitions 1.12–1.14 and Lemma 1.13, p.4.) *Needs:* `SFiltering`, Mathlib `MorphismProperty.multiplicativeClosure` and its localization/fraction machinery.

**Checks.**

- Identity maps are weak isomorphisms, including the identity of zero.
- A map which is neither an inflation nor a deflation is not an elementary generator.
- For the zero subcategory the elementary generators and their composites are exactly the isomorphisms; a multiplication-by-two map on `ℤ` is not among them.

Construct `sFilteringQuotient E A` as the Mathlib localization at these weak isomorphisms, with its additive structure, zero object, finite biproducts and exact structure. Its conflations are exactly the short complexes isomorphic to images of conflations of `E`. Prove the exact universal property: precomposition by `sFilteringQuotientFunctor` identifies exact functors out of the quotient with exact functors out of `E` killing `A`, including natural transformations. The API includes `sFilteringQuotientExact_conflation`, exactness of the quotient functor, `kill`, `lift`, and uniqueness of the factorization up to natural isomorphism. This is an exact localization, rather than the additive ideal quotient by maps through `A`. (Source: Schlichting §8.2, p.141, for the exact quotient and its conflations; *Delooping*, Definitions 1.14–1.15, p.4, Proposition 1.16 and its proof, pp.4–7.) *Needs:* the preceding calculus of fractions, native preadditive localization, 6.2 exact functors.

For left Ore squares, push out an inflation generator. For a deflation generator, factor its kernel map through an admissible A-subobject of the other target and quotient by that subobject. For cancellation after an inflation, factor the difference through its A-cokernel and quotient an admissible A-subobject containing its image; after a deflation cancellation is already literal. Induction extends both constructions to finite composites; passing to opposites gives right fractions. To construct the exact structure, first assume A idempotent complete: replace each weak denominator by an inflation with A-cokernel, lift finite diagrams of conflations simultaneously, and use the resulting common denominators to show that quotient pushouts of inflations and pullbacks of deflations remain universal. Their images are kernel–cokernel pairs, and admissible composites lift after another common denominator. For arbitrary A, embed in the relative completion consisting of objects U with U⊕A₀ in E for some A₀ in the idempotent completion of A. A finite diagram admits a common choice of these complements, so adding and then killing them identifies both quotient categories and their conflations. This transports the exact axioms back without assuming that E itself is idempotent complete. (Source: the same *Delooping* manuscript, Lemma 1.17, pp.4–7, proof of Proposition 1.16 and Lemma 1.20, p.7; the finite-complement argument supplies the last lemma's omitted verification.)

**Checks.**

- Every object of `A` maps to a zero object.
- For `A = 0` the quotient functor is an exact equivalence; in particular it is fully faithful.
- For `A = E` every quotient object is zero. In a product of two finite-dimensional vector-space categories, quotienting by the first factor gives the second factor, with its induced split exact structure.

Define `DualityStable E D A` by `A X ↔ A (D X)` and construct `sFilteringQuotientDuality` when this condition holds. The duality sends elementary deflations to elementary inflations and reverses weak-isomorphism composites; localization therefore descends the actual contravariant functor, bidual isomorphism and its coherence. Prove that the quotient form functor intertwines these dualities and that descended duality preserves reversed conflations. (Source: Schlichting §8.2, p.141, paragraph preceding Theorem 8.2.) *Needs:* the exact quotient and 6.2 `ExactCategoryDuality`.

**Checks.**

- Both the zero and whole subcategories are stable under every strong duality.
- A subcategory containing `X` but excluding `D X` fails the stability test and cannot use this construction.
- The bidual identification on the quotient is the image of the original one. Sign twisting before or after descent gives the same duality; it does not identify symmetric and alternating spaces.

Prove `hermitianFilteringLocalization`: if `A` is also idempotent complete, `|Qʰ A| → |Qʰ E| → |Qʰ(E/A)|` is a pointed homotopy fibre sequence over zero. Build this result here, after the quotient, using the hermitian Q-spans, comma-category contractions and isotropic reduction; the hermitian envelope quotients of 6.7 are its exact-category applications. The perfect-complex localization of 6.9.2 uses the distinct stable construction of 6.8a. (Source: Schlichting, §8.2, Theorem 8.2, p.141, and its proof, pp.141–153.) *Needs:* 6.3 isotropic reduction, 6.5 hermitian Q, 6.1 Quillen Theorems A/B, the duality-stable quotient above.

**Checks.**

- With `A = 0` the fibre over zero is contractible.
- With `A = E` the sequence has contractible third term and identifies the fibre with `|Qʰ E|`.
- Idempotent completeness is retained, and no surjectivity of `W₀(E) → W₀(E/A)` follows; Schlichting Remark 8.3 supplies this warning.

### 6.7 Hermitian cones, suspension and the nonconnective spectrum

Define `HermitianConeDiagram` (6.7.1): C0(E,E) is the full subcategory of functors on the linear order N⊔N-op, all forward positions preceding every backward position. Forward arrows are inflations, backward arrows deflations. For a uniform k, all crossing arrows `U_i→U^(i+k)` are inflations and `U_(i+k)→U^i` deflations.
The full-subcategory object is an actual functor with the specified admissibility conditions. Its basic theory retains the underlying functor on N⊔N-op, the constant-diagram embedding of an exact object, and a single natural number controlling both crossing families.
(Source: Schlichting2010, §9.1, printed pp.154–155.)
*Needs:* Mathlib `CategoryTheory.ObjectProperty.FullSubcategory`, 6.2 `ExactCategoryDuality.ofExactFunctor`.
**Checks.**

- Constant diagrams satisfy the conditions with k=0.
- A diagram whose forward map is multiplication by 2 on a projective Z-module fails inflation.
- Separate crossing bounds that are unbounded in i do not supply a cone object.
- The constant diagram on `X` has `X` at every forward and backward position.

6.7.2. Prove that the cone conditions are closed under pointwise conflations, giving the induced exact structure on C0(E,E).
(Source: Schlichting2010, §9.1, printed p.155.)
*Needs:* 6.7.1 `HermitianConeDiagram`.

Construct `coneLowerShift` (6.7.3): The forward-row shift U[k] replaces `U_i` by `U_(i+k)` and leaves `U^i` unchanged; the backward-row shift `U^[k]` replaces `U^i` by `U^(i+k)` and leaves `U_i` unchanged. Their natural maps are U→U[k] and `U^[k]→U`. The shifts commute and preserve pointwise conflations.
The basic theory includes the lower-row reindexing exact endofunctor; the upper-row reindexing exact endofunctor; the natural map from the identity to the lower shift; the natural map from the upper shift to the identity.
(Source: Schlichting2010, §9.1, printed p.155.)
*Needs:* 6.7.1 `HermitianConeDiagram`.
**Checks.**

- The zero shift is the identity.
- Two lower shifts add their indices.
- A lower and an upper shift commute.
- The lower shift leaves backward components unchanged and the upper shift leaves forward components unchanged.

6.7.4. Prove that dualizing a cone diagram exchanges its forward and backward rows and interchanges the lower and upper shifts, reversing the comparison maps.
(Source: Schlichting2010, §9.1, printed p.155.)
*Needs:* 6.7.3 `coneLowerShift`, 6.2 `ExactCategoryDuality.ofExactFunctor`.
**Checks.**

- The forward row of the dual diagram is the dual of the backward row, and the zero extension and the swindle commute with duality up to the canonical isomorphism.

Construct `ConeFraction` (6.7.5): The cone morphisms U→V are the filtered colimit of `Hom_C0(U^[i],V[j])`; representatives agree after sufficiently increasing both shift indices.
The basic theory includes a shifted middle map and its two indices; increasing both shift indices by composing the canonical shift maps; equality of those specific advanced maps at a common larger shift; shifting the two representatives to compose; the new indices are their sums; the universal comparison to categorical localization.
(Source: Schlichting2010, Definition 9.1, printed pp.155–156.)
*Needs:* 6.7.3 `coneLowerShift`.
**Checks.**

- Unshifted maps embed faithfully.
- Every lower and upper comparison map becomes invertible.
- Constant-diagram morphisms agree with the original E morphisms.
- Advancing a fraction to its own indices does nothing; advancing it changes its indices to the chosen ones and does not change its arrow in the localization.

6.7.6. Prove that the representative g[j] composed with `f^[k]` defines associative, representative-independent composition with the shift comparisons as identities.
(Source: Schlichting2010, Definition 9.1, printed pp.155–156.)
*Needs:* 6.7.5 `ConeFraction`.

6.7.7. Prove that a sequence in C(E,E) is a conflation exactly when it is isomorphic to a localized pointwise conflation; these sequences form an exact structure and duality descends.
(Source: Schlichting2010, Lemma 9.2 and full proof, printed pp.156–158.)
*Needs:* Mathlib `CategoryTheory.MorphismProperty.Localization`, `CategoryTheory.MorphismProperty.Q`, 6.7.2, 6.7.6, 6.7.4.

6.7.8. Prove that the constant-diagram embedding E→C(E,E) is fully faithful, exact and reflects conflations.
(Source: Schlichting2010, Lemma 9.3 and full proof, printed pp.158–159.)
*Needs:* 6.7.7.

6.7.9. Prove that for idempotent-complete E, its fully exact constant inclusion into C(E,E) satisfies all four s-filtering conditions.
(Source: Schlichting2010, Lemma 9.3 full proof, printed pp.158–159.)
*Needs:* 6.7.8, 6.7.3 `coneLowerShift`.

6.7.10. Prove that for the fully exact inclusion A⊂U of the source, C(A,A)/A→C(U,A)/U is an exact duality-preserving equivalence.
(Source: Schlichting2010, Lemma 9.4 and full proof, printed pp.159–160.)
*Needs:* 6.7.7, 6.7.9.

Construct `coneZeroExtension` (6.7.11): The simultaneous backward shift [-1] inserts zero at index 0 in both rows and takes the old (i−1)-component at i≥1; it is exact and duality-preserving.
The basic theory includes the diagram functor with the initial zero inserted; both components at zero are zero objects; both successor components recover the original components.
(Source: Schlichting2010, Lemma 9.5 proof, printed p.160.)
*Needs:* 6.7.1 `HermitianConeDiagram`.
**Checks.**

- The new zero-position component is zero.
- Its index-one component is the original index-zero component.
- Duality commutes with this simultaneous shift.

Construct `coneSwindle` (6.7.12): T is the pointwise sum of all nonnegative iterates of the zero-extension shift. At index i only the first i+1 terms contribute, so no countable coproduct hypothesis on E is introduced.
The basic theory includes the locally finite diagonal sum exact endofunctor; the i-th component is the finite sum of shifted source components; the simultaneous dual shift makes T a form functor.
(Source: Schlichting2010, Lemma 9.5 proof, printed pp.160–161.)
*Needs:* 6.7.11 `coneZeroExtension`, 6.2 `orthogonalSum`.
**Checks.**

- At index zero T has the original zero-index object.
- At index one its component is U1⊕U0.
- For the zero diagram every component is zero.

6.7.13. Prove T sends both shift comparison families to isomorphisms in C(E,E), hence descends as an exact form endofunctor.
(Source: Schlichting2010, Lemma 9.5 proof, printed p.161.)
*Needs:* 6.7.12 `coneSwindle`, 6.7.6.

6.7.14. Prove that on the localized cone, the exact form functors id orthogonal-sum T and T are naturally isometric.
(Source: Schlichting2010, Lemma 9.5 proof, printed pp.160–161.)
*Needs:* 6.7.13.

Construct `hermitianCone` (6.7.15): for the small exact category E with strong exact duality, C(E,E) is the exact diagram category of Schlichting section 9.1, localized at its specified shift morphisms, with induced strong exact duality and its embedded copy of E.
C(E,E) is the filtered diagram/cone category of §9, not a ring of dummy symbols. Do not replace a hermitian cone by the ordinary K-theory cone without a duality comparison.
The basic theory includes the diagram cone category with exact structure and strong duality; the canonical functor from genuine cone diagrams to their shift localization; each specified shift morphism becomes an isomorphism under that localization.
(Source: Schlichting2010, §9.1, Definition 9.1 and Lemmas 9.2–9.4, printed pp.154–160.)
*Needs:* 6.7.7, 6.7.8.
**Checks.**

- The cone of the zero exact category is equivalent to the zero exact category.
- The shift maps chosen for localization become isomorphisms.
- The embedded E objects retain their original morphisms, exact conflations and pairings.

6.7.16. Prove GW(C(E,E)) is contractible, using the source exact form endofunctor T and its natural form isomorphism id orthogonal-sum T isomorphic to T.
C(E,E) is the filtered diagram/cone category of §9, not a ring of dummy symbols. Do not replace a hermitian cone by the ordinary K-theory cone without a duality comparison.
(Source: Schlichting2010, printed pp.159–162, Lemma 9.5, Corollary 9.6, Definition 9.10.)
*Needs:* 6.7.14, 6.5.13.
**Checks.**

- In degree zero the swindle reads `[X] + [T X] = [T X]` in `GW₀(C(E,E))` for every symmetric space X, so `GW₀(C(E,E)) = 0`.
- Applying the forgetful functor to `id ⊥ T ≅ T` makes the ordinary `K(C(E,E))` contractible as well; in `K₀` the relation `[A] + [T A] = [T A]` forces `[A] = 0`.
- For the zero exact category, `C(0,0)` is zero and its GW space is a point.

Construct `hermitianSuspension` (6.7.17): for idempotent-complete exact E with strong exact duality, `S_h E=C(E,E)/E` is Schlichting's hermitian suspension, the actual filtering exact quotient of the diagram cone, equipped with its induced strong exact duality.
C(E,E) is the filtered diagram/cone category of §9, not a ring of dummy symbols. Do not replace a hermitian cone by the ordinary K-theory cone without a duality comparison.
The basic theory includes the specified exact quotient with induced strong duality; compatible exact form functors induce suspension form functors; the quotient form functor from the cone intertwines the induced suspension duality with the cone duality.
(Source: Schlichting2010, printed pp.159–162, Lemma 9.5, Corollary 9.6, Definition 9.10.)
*Needs:* 6.7.15 `hermitianCone`, 6.6a `hermitianFilteringLocalization`, 6.7.9.
**Checks.**

- The cone GW space is contractible by id⊥T≅T.
- The quotient is by the embedded E and retains exact duality.
- Every constant diagram from E has zero image in the filtering quotient C(E,E)/E.

6.7.18. Prove that the idempotent-completion map Omega `GW(S_h E) ->` Omega `GW(completion(S_h E))` is an equivalence, by hermitian cofinality.
No invertibility of two is imposed on this exact-category model.
(Source: Schlichting2010, printed p.162, Theorem 9.11 and Remark 9.12.)
*Needs:* 6.7.17 `hermitianSuspension`, 6.6.4.
**Checks.**

- Before looping, cofinality (6.6.4) gives only injectivity `GW₀(S_h E) → GW₀(completion(S_h E))`; the loop functor removes this degree, since `π_i Ω GW = GW_(i+1)` for `i ≥ 0`.
- In every degree `i ≥ 0`, `π_i` of the looped map is `GW_(i+1)(S_h E) → GW_(i+1)(completion(S_h E))`, an isomorphism by 6.6.4.
- If `S_h E` is already idempotent complete, the completion map is an equivalence of categories with duality and the statement is the identity.

6.7.19. Prove that for idempotent-complete exact E with strong exact duality, GW(E) is equivalent to Omega `GW(S_h E)`.
No invertibility of two is imposed on this exact-category model.
(Source: Schlichting2010, printed p.162, Theorem 9.11 and Remark 9.12.)
*Needs:* 6.7.17 `hermitianSuspension`, 6.6a `hermitianFilteringLocalization`, 6.7.16.
**Checks.**

- Idempotent completion is explicitly retained before iteration.
- The analogous `Ω|Qʰ(S_h E)|` completion map is not always a `π_0` isomorphism.

Construct `nonconnectiveHermitianSpectrum` (6.7.20): Iterating idempotent-completed hermitian suspension gives the Omega-spectrum with levels GW(E), `GW(completion(S_h E))`, `GW(completion(S_h^2 E))`, and so on, and structure equivalences induced by hermitian delooping. Its homotopy groups in all integer degrees are the nonconnective hermitian groups.
Keep hermitian structure maps and all idempotent completions. The sequence of `|Qʰ(˜S_hⁿ E)|` spaces alone is generally not an Ω-spectrum.
The basic theory includes the completed hermitian-suspension Ω-spectrum; each adjacent structure map is a loop equivalence; the homotopy group in any integer degree is the corresponding nonconnective hermitian group, with the fixed suspension convention.
(Source: Schlichting2010, printed p.162, Remark 9.12.)
*Needs:* 6.7.19, 6.7.18, 6.5.12 `higherGrothendieckWittGroup`.
**Checks.**

- For the zero exact category, all integer-degree nonconnective hermitian groups are zero.
- For HE negative groups recover nonconnective K groups.
- If an exact category has nonzero negative K group, its hyperbolic Qh-only tower fails an adjacent loop equivalence; replacing the fibre levels by Qh levels loses that group.

6.7.21. Prove that for the hyperbolic exact category HE with its exchange duality, the completed-suspension nonconnective hermitian spectrum is naturally equivalent to the nonconnective K-theory spectrum of 6.1.5 of E.
Keep hermitian structure maps and all idempotent completions. The sequence of `|Qʰ(˜S_hⁿ E)|` spaces alone is generally not an Ω-spectrum.
(Source: Schlichting2010, printed p.162, Remark 9.12.)
*Needs:* 6.7.20 `nonconnectiveHermitianSpectrum`, 6.1.5 `nonconnectiveKSpectrum`.
**Checks.**

- Positive degrees agree with Quillen K groups; degree zero uses the idempotent-completed derived-category convention of the imported spectrum.

### 6.8 Formations

Define `Formation` (6.8.1): A formation is a perfect symmetric space with two specified admissible Lagrangians. An isometry must carry each named Lagrangian to the corresponding one.
The basic theory includes a symmetric space and two actual ExactLagrangian objects; the first admissible Lagrangian; the second admissible Lagrangian; exchange of the two named Lagrangians.
(Source: Schlichting2010, §4.3, printed pp.119–120.)
*Needs:* 6.2 `ExactLagrangian.ofConflation`, 6.2 `SymmetricIsometry`.
**Checks.**

- Using the same Lagrangian twice gives a trivial formation class.
- Interchanging the Lagrangians reverses its class.
- Over Q, the two coordinate Lagrangians of the hyperbolic plane are a formation; a non-isotropic coordinate does not qualify.

Construct `FormationGroup` (6.8.2): The formation group is the free abelian group on formation isometry classes, modulo orthogonal additivity, concatenation [L1,L2]+[L2,L3]=[L1,L3], and common admissible isotropic reduction.
The basic theory includes the actual group quotient by the three relation families; the class of a formation; the three-Lagrangian concatenation relation; common admissible isotropic reduction leaves the class unchanged; a function on formation classes respecting all three relations induces a unique additive map.
(Source: Schlichting2010, §4.3, printed pp.119–120.)
*Needs:* 6.8.1 `Formation`, 6.2 `orthogonalSum`, 6.3.7 `isotropicReduction`, Mathlib `FreeAbelianGroup`.
**Checks.**

- The class [L,L] is zero by concatenation.
- Swapping gives its additive negative.
- Reducing both Lagrangians by a common admissible isotropic subobject preserves the formation class.

For finite-dimensional rational vector spaces with their usual linear duality and nondegenerate symmetric pairings, construct `rationalFormationParity : FormationGroup →+ ZMod 2`. On a formation (X,L₁,L₂) it is `δ(L₁,L₂)=(dim_Q L₁−dim_Q(L₁∩L₂))` mod 2. Prove isometry invariance, orthogonal additivity, the three-Lagrangian identity δ(L₁,L₂)+δ(L₂,L₃)=δ(L₁,L₃), and invariance under common isotropic reduction, so `FormationGroup.lift` gives the map. For concatenation, identify `(−1)^δ` with the determinant of an isometry carrying L₁ to L₂: a hyperbolic basis exchanges precisely dim L₁−dim(L₁∩L₂) coordinate pairs, and the stabilizer of a Lagrangian has determinant one. For reduction by U⊆L₁∩L₂, both dimensions in the difference decrease by dim U. Its API includes evaluation on generators and compatibility with sums, concatenation and reduction.
(Source: Schlichting2010, §4.3, the three formation relations, printed pp.119–120; QuadraticFormInvariants Layer 1, hyperbolic decomposition, for the determinant argument.)
*Needs:* 6.8.2 `FormationGroup.lift`, finite-dimensional rational linear duality, Mathlib submodule intersection and finrank, and QuadraticFormInvariants Layer 1.
**Checks.**

- On H(Q), the two coordinate Lagrangians have intersection zero and parity 1; their formation class is nonzero.
- The orthogonal sum of two coordinate formations has parity 0, since its Lagrangian dimension is 2 and its intersection is zero.
- On H(Q)⊥H(Q), with `B(e_i,f_j)=δ_ij` and zero same-coordinate pairings, (span(e₁,e₂),span(e₁,f₂)) has parity 1. Reduction by Qe₁ gives the rank-one coordinate formation and preserves its nonzero class.

6.8.3. Prove that sending (X,L1,L2) to the loop formed by the L1 path followed by the inverse L2 path identifies the formation group with π1|Qh E| at zero.
(Source: Schlichting2010, Proposition 4.9 and full proof, printed pp.120–121; Lemma 4.15 full proof pp.123–124.)
*Needs:* 6.8.2 `FormationGroup`, 6.5.7 `HermitianQ`, 6.1.6 `groupCompletion`.

6.8.4. Prove that the homomorphism from formations to ExactK0 sending a formation to [L1]−[L2] has image equal to the kernel of the hyperbolic homomorphism.
(Source: Schlichting2010, Lemma 4.10 and full proof, printed p.121.)
*Needs:* Tau Ceti `TauCeti.ExactK0.of`, 6.8.2 `FormationGroup`, 6.4 `grothendieckWittHyperbolic`, 6.4.5.

**Wall quadratic forms.** Let R be a commutative ring and ε∈R with ε²=1, and put `Q_ε(R)=R/(1−ε)R`. Since (1+ε)(1−ε)=0, multiplication by 1+ε is a well-defined map from Q_ε(R) to R. Over ℤ, with ε=±1, Q₁(ℤ)=ℤ and Q₋₁(ℤ)=ℤ/2. For a finitely generated projective R-module M, define `WallQuadraticForm R ε M` as an R-bilinear pairing λ:M×M→R with λ(y,x)=ελ(x,y) whose adjoint M→Hom_R(M,R) is bijective, together with a quadratic refinement μ, a Mathlib `QuadraticMap` from M to Q_ε(R), whose polar `QuadraticMap.polar` sends (x,y) to the class of λ(x,y) and which satisfies λ(x,x)=(1+ε)μ(x). Pairing and refinement are functions on the whole module; no basis is stored. Over ℤ the diagonal condition follows from the others: for ε=1 the polar gives λ(x,x)=2μ(x), so these forms are exactly the even unimodular ones, and for ε=−1 the pairing is alternating because λ(x,x)=−λ(x,x), while μ is additional ℤ/2-valued data. If 2 is a unit and ε=1, μ(x)=λ(x,x)/2 is determined by λ. For ε=1 over ℤ compare the forms with Tau Ceti's `TauCeti.IntegralLattice` satisfying `TauCeti.IntegralLattice.IsUnimodular` and `TauCeti.IntegralLattice.IsEven`, through μ(x)=λ(x,x)/2 written out. The API consists of isometries (linear equivalences preserving λ and μ); orthogonal sum; the negative (M,−λ,−μ); the hyperbolic form `WallQuadraticForm.hyperbolic R ε F` on F⊕Hom_R(F,R) for a finitely generated projective F, with λ((x,f),(y,g))=f(y)+εg(x) and μ(x,f) the class of f(x); and Lagrangians, the direct summands L equal to their λ-orthogonal on which μ vanishes. Prove `WallQuadraticForm.isometry_hyperbolic_of_lagrangian`: a form with a Lagrangian L is isometric to the hyperbolic form on L by an isometry restricting to the identity of L. Take any complement of L, identify it with Hom_R(L,R) through λ, and correct it by a map into L chosen so that μ vanishes on the corrected complement; on a projective module μ is the diagonal of a bilinear form, which makes this correction possible. Define `wallFormGroup ε` for ε=±1 as the set of forms over ℤ on ℤⁿ, n∈ℕ, modulo stable isometry: M and M' are identified when M⊕H_ε(ℤᵃ) and M'⊕H_ε(ℤᵇ) are isometric for some a and b. Orthogonal sum makes it an abelian group whose zero is the class of the hyperbolic forms; M⊕(−M) has the diagonal as a Lagrangian, so the negative is the inverse. Every Lagrangian of a form on ℤⁿ is free, so a form has class zero exactly when some stabilization of it has a Lagrangian, and an additive function on isometry classes of forms that vanishes on hyperbolic forms factors uniquely through `wallFormGroup ε`.
(Source: Ranicki, *Foundations of algebraic surgery*, arXiv:math/0111315v1, §2, printed pp.5–6: (−1)ⁱ-quadratic forms with their refinement μ, nonsingularity, Lagrangians, the criterion that a nonsingular form has a Lagrangian exactly when it is isomorphic to the hyperbolic form on it, and the even-dimensional L-group as stable isomorphism classes modulo hyperbolic forms, all on finitely generated free modules over a ring with involution. The proof sketched here applies unchanged to finitely generated projective modules.)
*Needs:* Mathlib `QuadraticMap`, `QuadraticMap.polar`, `Module.Projective` and `Module.Finite`; Tau Ceti `TauCeti.IntegralLattice`, `TauCeti.IntegralLattice.IsUnimodular` and `TauCeti.IntegralLattice.IsEven`.
**Checks.**

- The pairing xy on ℤ is symmetric and unimodular but not even, so it carries no refinement with ε=1: 2μ(1)=1 has no solution in ℤ.
- In H₁(ℤ), λ(e,f)=1 and μ(e)=μ(f)=0 give μ(ae+bf)=ab, so ℤe and ℤf are its only Lagrangians. With ε=−1 the refinement μ(e)=μ(f)=1 has the same alternating pairing as the hyperbolic one but no Lagrangian, since a²+ab+b² is odd whenever a and b are coprime; the pairing alone cannot see the difference.
- E₈ with μ=λ(x,x)/2 is a form with ε=1 of signature 8. Signature is additive and zero on hyperbolic forms, so its class in `wallFormGroup 1` is nonzero.
- Over ℤ/4 with ε=−1, the pairing with matrix [[2,1],[−1,2]] is ε-symmetric and nonsingular, its determinant 5 being a unit, and its reduction modulo 2 is the polar of a refinement with any values at e₁ and e₂. But λ(e₁,e₁)=2≠0=(1+ε)μ(e₁), so the diagonal condition excludes it; over such rings it is not implied by the polar condition.

**The Arf invariant.** For a field K of characteristic two write ℘(a)=a²+a, an additive map, and K/℘(K) for the quotient by its image. A quadratic form q on a finite-dimensional K-space V, a Mathlib `QuadraticMap` from V to K, is nonsingular when its polar form `QuadraticMap.polarBilin q` is nondegenerate (`LinearMap.Nondegenerate`). The polar form is then alternating, V has even dimension 2m, and V has a symplectic basis (e_i,f_i) for it. Define `arfInvariant q` in K/℘(K) as the class of Σ_i q(e_i)q(f_i). Prove that it does not depend on the symplectic basis, that it is invariant under isometry and additive on orthogonal sums, and that it vanishes on the zero space and on the hyperbolic plane q(x,y)=xy. Every nonsingular form is an orthogonal sum of planes αx²+xy+βy², whose invariant is the class of αβ; the plane x²+xy+ay² has invariant the class of a. Over a finite field K of characteristic two, ℘ has kernel 𝔽₂ and its image is the kernel of the absolute trace, since both have index two and Tr(a²)=Tr(a), so the trace identifies K/℘(K) with 𝔽₂. For K = 𝔽₂ this algebra, the invariant with its basis independence, isometry invariance and additivity, the decomposition into hyperbolic and anisotropic planes, the classification by dimension and Arf invariant, the zero counts and the Lagrangian criterion, is GeometricTopology Layer 4.3.1's finite quadratic Arf algebra, consumed under gap:finite-quadratic-arf; this roadmap adds its extension to every finite field K of characteristic two. Over such a field prove that a nonsingular form is an orthogonal sum of hyperbolic planes and at most one anisotropic plane, that nonsingular forms of equal dimension are isometric exactly when their Arf invariants agree, and that a nonsingular form has a Lagrangian, a subspace of half the dimension on which q vanishes, exactly when its Arf invariant is zero; in dimension zero the zero subspace is a Lagrangian. Count zeros: with |K|=Q and dim V=2m, a nonsingular form has Q^(2m−1)+(Q−1)Q^(m−1) zeros when its Arf invariant is zero and Q^(2m−1)−(Q−1)Q^(m−1) otherwise. For the additive character χ(a)=(−1)^(Tr a), the sum Σ_x χ(cq(x)) is multiplicative on orthogonal sums, equals Q on the hyperbolic plane and −Q on an anisotropic plane, and does not change when q is replaced by cq for c≠0, since cq has the same Arf invariant; averaging over c gives the count. Define `finiteArfInvariant q` in `ZMod 2` as 0 when Q times the number of zeros of q exceeds |V|, and 1 otherwise; for nonsingular q it is the trace of `arfInvariant q`, and over 𝔽₂ it is the value q takes on more than half of the vectors. The two classification statements over a finite field of characteristic two are the headlines `finiteArfInvariant_eq_zero_iff_exists_lagrangian` and `quadraticMap_equivalent_iff_finiteArfInvariant`; at K = 𝔽₂ they are the supplier's two headline facts, and the route above is what reaches them for every Q.
(Source: Elman–Karpenko–Merkurjev, *The Algebraic and Geometric Theory of Quadratic Forms*, author-hosted final manuscript: §13, p.61, the discriminant of a nondegenerate even-dimensional form as the class of the centre of its even Clifford algebra, which involves no basis; Example 13.5(2), p.62, its value, the class of Σaᵢbᵢ on [a₁,b₁]⊥⋯⊥[aₙ,bₙ] in characteristic two, the Arf invariant; Lemma 13.4, p.62, additivity on orthogonal sums; Proposition 13.2 and Corollary 13.3, p.62, a binary form is determined up to similarity by it and is hyperbolic exactly when it is trivial; Example 7.6, p.41, [1,a] is isotropic exactly when a∈℘(K). Cameron, *Projective and Polar Spaces*, second edition, author-hosted, Chapter 6: Theorem 6.7, p.84, a nonsingular quadratic form is an orthogonal sum of hyperbolic lines and an anisotropic germ, whose number and isometry type are invariants; §6.4, p.89, a maximal totally singular subspace has dimension the number of hyperbolic lines; Theorem 6.10(a), p.86, with Exercise 3, p.88, for characteristic two, an anisotropic form over a finite field has at most two variables and is unique in each dimension; Table 6.1, p.93, and Theorem 6.13, p.94, the number (q^r−1)(q^(r+ε)+1)/(q−1) of singular points of a form of polar rank r, with ε=−1 for the hyperbolic and ε=1 for the elliptic type, which multiplied by q−1 and increased by one gives the two zero counts above. The description over 𝔽₂ is the case Q=2 of these counts.)
*Needs:* Mathlib `QuadraticMap`, `QuadraticMap.polarBilin`, `LinearMap.Nondegenerate`, `QuadraticMap.Equivalent`, `CharP`, `Nat.card` and `Algebra.trace`.
**Checks.**

- Agreement with the supplier: over 𝔽₂, xy takes the value 1 at one of the four vectors and x²+xy+y² at three; their Arf invariants are 0 and 1, as GeometricTopology Layer 4.3.1 computes them, and only xy has a Lagrangian, the line spanned by (1,0).
- The orthogonal sum of two copies of x²+xy+y² over 𝔽₂ has Arf invariant 0 and so has a Lagrangian, although neither summand has one.
- Over 𝔽₄, ℘(𝔽₄)=𝔽₂, so x²+xy+y² has Arf invariant zero and is hyperbolic over 𝔽₄ although it is anisotropic over 𝔽₂; with ω a primitive cube root of unity, x²+xy+ωy² has invariant the class of ω, which is nonzero because its trace ω+ω² is 1. The hyperbolic plane over 𝔽₄ has 7 zeros among 16 vectors, and 4·7>16.
- On 𝔽₂² the form x² is singular, its polar form being zero. It vanishes on the line x=0, of half the dimension, but it has only two zeros, 2·2 does not exceed 4, and `finiteArfInvariant` is 1: the Lagrangian criterion needs nonsingularity.

**Wall formations.** Define `WallFormation R ε` as a form M of `WallQuadraticForm R ε` together with an ordered pair (F,G) of Lagrangians; an isomorphism of formations is an isometry carrying F to F' and G to G', and orthogonal sum is componentwise. A formation is elementary when F and G are complementary, F⊕G=M, or when they have a common complementary Lagrangian H, F⊕H=M=G⊕H. By `WallQuadraticForm.isometry_hyperbolic_of_lagrangian` every (M;F,F) is elementary by the second clause, and the hyperbolic formation (H_ε(F);F,Hom_R(F,R)) is elementary by the first, so hyperbolic stabilization is among the elementary relations. Define `wallFormationGroup ε` for ε=±1 as the set of formations over ℤ on ℤⁿ, n∈ℕ, modulo the equivalence relation generated by isomorphism and by adding or removing an elementary summand. The quotient is by this generated relation, not by an arbitrary setoid, and the relation is compatible with orthogonal sum. Prove that orthogonal sum makes it an abelian group, that the class of (M;G,F) is the negative of the class of (M;F,G), that an additive function on isomorphism classes of formations that vanishes on elementary formations factors uniquely through it, and that every formation is isomorphic to (H_ε(ℤⁿ);ℤⁿ,α(ℤⁿ)) for an isometry α of H_ε(ℤⁿ), where ℤⁿ is the first summand. In this description, isometries preserving ℤⁿ or Hom(ℤⁿ,ℤ), and the coordinate flip, give elementary formations. Define `wallLGroup n` for n∈ℕ by the parity split: for n=2q it is `wallFormGroup ((−1)^q)` and for n=2q+1 it is `wallFormationGroup ((−1)^q)`, so it depends only on n modulo 4. These quadratic formations are different objects from `FormationGroup` above, whose forms are symmetric spaces in an exact category; the two are related only through the Poincaré complexes of 6.10a.
(Source: Ranicki, *Foundations of algebraic surgery*, arXiv:math/0111315v1, §2, printed pp.6–7, for formations as forms with an ordered pair of Lagrangians and for the odd-dimensional L-group as stable isomorphism classes of formations, stabilized by the formations whose Lagrangians are complementary or have a common complementary Lagrangian; ibid. p.5 for its origin in Wall's group of automorphisms of quadratic forms.)
*Needs:* `WallQuadraticForm` and `WallQuadraticForm.isometry_hyperbolic_of_lagrangian` above.
**Checks.**

- On H_ε(ℤ) the formations (ℤe,ℤf) and (ℤe,ℤe) are elementary, by the first and second clauses.
- On H₋₁(ℤ) with μ(e)=μ(f)=0, the line ℤ(e+2f) is a Lagrangian, since μ(e+2f)=2≡0. The formation (ℤe,ℤ(e+2f)) is elementary with common complement ℤf, although ℤe and ℤ(e+2f) are not complementary: their sum has index two.
- Since (−1)^(q+2)=(−1)^q, `wallLGroup (n+4)` and `wallLGroup n` are the same group; `wallLGroup 1` uses formations with ε=1 and `wallLGroup 3` formations with ε=−1.

**Integral surgery calculations.** Prove `wallFormGroupSignature`: for ε=1, sending a form to its signature divided by eight is an isomorphism from `wallFormGroup 1` to ℤ, and the class of `TauCeti.IntegralLattice.typeE₈RootLattice`, with μ half its norm, goes to 1. The signature of an even unimodular form is divisible by eight by Tau Ceti's `TauCeti.IntegralLattice.eight_dvd_sigPos_sub_sigNeg_of_isUnimodular`; it is additive and zero on hyperbolic forms. For injectivity, add hyperbolic planes to two forms of equal signature until they have equal rank and are indefinite; both ranks are even, IntegralLattices milestone 6A makes them isometric, and an isometry of even forms preserves μ=λ(x,x)/2. Prove `wallFormGroupArf`: for ε=−1, sending (M,λ,μ) to the Arf invariant of the quadratic form that μ induces on M/2M is an isomorphism from `wallFormGroup (−1)` to ℤ/2. The induced form is well defined, because μ(x+2y)=μ(x)+4μ(y)+2λ(x,y)=μ(x) in ℤ/2, and nonsingular, because λ is unimodular; the hyperbolic form goes to 0 and the plane with μ(e)=μ(f)=1 to 1. For injectivity, λ has a symplectic basis over ℤ because it is unimodular and alternating; two forms of equal rank and equal Arf invariant have isometric reductions over 𝔽₂ by GeometricTopology Layer 4.3.1's classification of nonsingular quadratic forms over 𝔽₂ by dimension and Arf invariant (gap:finite-quadratic-arf); reduction Sp_(2m)(ℤ)→Sp_(2m)(𝔽₂) is surjective, and a lift of the 𝔽₂-isometry preserves μ, which factors through M/2M. Prove `wallFormationGroup_eq_zero`: for ε=±1 every formation over ℤ has class zero. Send an isometry α of a hyperbolic form to the class of (H_ε(ℤⁿ);ℤⁿ,α(ℤⁿ)); this is a homomorphism on the stable isometry group, surjective by the normal form above, and it kills the isometries preserving ℤⁿ or Hom(ℤⁿ,ℤ) and the flip. Over ℤ these generate the stable isometry group: Wall's simply connected odd-dimensional calculation reduces a stable isometry to a block-diagonal one by isometries of the first two kinds, and SL_n(ℤ) is generated by elementary matrices. Together, `wallLGroup n` is ℤ, 0, ℤ/2 and 0 for n congruent to 0, 1, 2 and 3 modulo 4, through the signature over eight and the Arf invariant.
(Source: Wall, §13A, Theorem 13A.1; Ranicki 1981, §4.3, Proposition 4.3.1 and its proof; Ranicki, *Foundations of algebraic surgery*, arXiv:math/0111315v1, §5, Example, printed p.15, for the values ℤ, 0, ℤ/2, 0 detected by the signature over eight and the Arf invariant; Kervaire–Milnor, *Groups of homotopy spheres I*, Ann. of Math. 77 (1963), 504–537, §§7–8, for the signature-over-eight and Arf normalizations.)
*Needs:* the three preceding paragraphs; GeometricTopology Layer 4.3.1 (gap:finite-quadratic-arf); Tau Ceti `TauCeti.IntegralLattice.eight_dvd_sigPos_sub_sigNeg_of_isUnimodular`, `TauCeti.IntegralLattice.typeE₈RootLattice`, `TauCeti.IntegralLattice.isEven_typeE₈RootLattice` and `TauCeti.IntegralLattice.isUnimodular_typeE₈RootLattice`; IntegralLattices milestone 6A.
**Checks.**

- E₈ goes to 1 and E₈(−1), with negated pairing and refinement, to −1; their sum is indefinite even unimodular of signature 0, isometric to eight hyperbolic planes by IntegralLattices milestone 6A, and has class zero.
- The symmetric line ⟨1⟩ is not a form with ε=1 and has signature 1, which eight does not divide.
- The Arf-one plane over ℤ goes to 1. The sum of two copies has Arf invariant 0, so it is stably hyperbolic by `wallFormGroupArf`, although neither summand has a Lagrangian.

### 6.8a Derived duality and Poincaré spectra

**DG categories with weak equivalences and duality.** Fix a commutative coefficient ring R and use native `TauCeti.DGCategory R A`, enriched in `CochainComplex (ModuleCat R) ℤ`. For a noncommutative ring S in 6.10.5–6.10.6, its projective-module DG category is enriched over Z. Native composition takes Hom(X,Y)⊗Hom(Y,Z), with the Leibniz sign on the first factor. Explicit data enters through `TauCeti.DGCategoryData.toDGCategory`; Keller composition g∘f enters through `TauCeti.DGCategoryData.ofKeller`, which multiplies it by `(−1)^(|f||g|)` to obtain native composition. Use native enriched functors and their induced `mapDGHomotopyCategory`, and the signed opposite of `DG/Opposite/Basic.lean`. DGAInfinity Layer 5 supplies the pretriangulated envelope `pretr(C)` of finite twisted complexes, with shifts, finite sums and mapping cones; retracts use its separate perfect/Karoubi envelope. For a pointed full DG subcategory A₀, take its saturation: the objects vanishing in `H⁰(A^ptr)/H⁰(A₀^ptr)`. Use this saturated class as the acyclic predicate, and define `DGWeakEquivalences` on closed degree-zero maps as the maps becoming invertible in `H⁰(A^ptr)/H⁰(A₀^ptr)`, using the DG quotient comparison of DGAInfinity Layer 7 and its Hom-flatness/replacement hypotheses. Prove saturation, the cone criterion in the saturated pretriangulated acyclic subcategory, stability under duality, and agreement with quasi-isomorphisms for complexes. The API is localization and duality-preserving exact DG functors on these native carriers.

Define `DGDuality R A A₀` as a native enriched functor Aᵒᵖ→A, with closed degree-zero invertible bidual components, naturality on every homogeneous morphism and the involutive triangle identity, preserving A₀. The prototype `DGDuality.map_comp` states its signed composition law on native `TauCeti.DGHom`; `DGDuality.map_differential` states its chain-map law. Prove that these data induce native `Functor.IsInvolutiveDual` on H⁰ via `mapDGHomotopyCategory` and the canonical comparison H⁰(Aᵒᵖ)≃H⁰(A)ᵒᵖ. The opposite composition has sign `(−1)^(|f||g|)`. For bounded cochain complexes the conventions are `(DX)^i=D(X^(−i))`, `d_D^i=(−1)^(i+1)D(d_X^(−i−1))`, and `η_D^i=(−1)^iη_(X^i)`; on a homogeneous component `f:X^i→Y^j`, dualization sends it to `(−1)^(j(j−i))D(f):DY^(−j)→DX^(−i)`. Prove the differential, composition and bidual identities, restriction to native `Functor.IsInvolutiveDual` in degree zero, and the coherent shifted dualities `D^[r]`. The sign functions `dgOppositeSign`, `dgDualDifferentialSign`, `dgBidualSign` and `dgDualMorphismSign` make these conventions testable against integer degrees. The differential changes sign in degree zero, while the bidual does not.

For linear duality this component sign comes from the internal-Hom action `f↦(g↦(−1)^(|g||f|)gf)`: a functional on `Y^j` has degree `−j`, and `|f|=j−i`. Use this action to interpret SchlichtingDerived Example 1.30 with the stated source and target indices; see E17. The chain-map law applies to every homogeneous Hom cochain, including those that are not closed.

(Source: SchlichtingDerived, Definitions 1.24–1.26 and Examples 1.25–1.27, pp.18–19; Definition 1.29 and Example 1.30, pp.20–21, with the internal-Hom action of §1.11, p.22; Definition 1.35, p.24.) Needs the pinned DG declarations in the supplier inventory, DGAInfinity Layers 0–1 and 5–7, 6.2 involutive exact duality, and 6.1a stable categories. Check the complex duality formulas through `TauCeti.dgComp_linearHomComplex` and `DGCategoryData.ofKeller`, rather than identifying enriched composition with the raw componentwise composite.

**Checks.**

- The cone of `id_R` is acyclic, whereas the cone of multiplication by 2 on Z has H⁰=Z/2 and is not acyclic. A map cannot be declared a quasi-isomorphism merely because its terms are projective.
- Two degree-one maps acquire opposite-composition sign −1; degrees (0,1) and (1,2) give +1. For cochains f,g of degree one, native dgComp(f,g)=−g∘f, while Keller composition is g∘f. Applying duality through the native opposite retains both braiding signs.
- The dual differential signs in degrees −1,0,1 are +1,−1,+1, and the bidual signs are −1,+1,−1. For the two-term complex Z→²Z these signs make D² chain-isomorphic to the original complex.
- For a degree-one map from degree i=1 to j=2, the morphism sign is +1; i=0,j=1 gives −1 and i=−1,j=1 gives +1. Degree-zero morphisms have sign +1.
- Over `ℚ`, take `X=ℚ[0]`, `Y=(ℚ→id ℚ)` in degrees 0,1 and the nonclosed degree-zero cochain `f⁰=id`. Then `(δf)⁰=id`, `d_DY^(−1)=id` and `(Df)⁰=id`. Both `(D(δf))^(−1)` and `(δ(Df))^(−1)=0−(Df)⁰d_DY^(−1)` equal `−id`. The degree-one dualization sign is essential even though f has degree zero.

**Perfect derived enhancement and derived Hom.** Construct `PerfectDerivedInfinity R` from bounded complexes of finitely generated projective R-modules, using EnhancedDerivedSheaves E0.6's DG nerve and E5:abstract.4's `idemCompletion`, and BordismFormalGroups F6.5's relative localization (“Coherent model diagrams and stable enhancements”). Retain the nerve's reindexing m↦−m, Koszul factor order and `dgNerve_shift_cone_comparison`. Its homotopy category is the full perfect subcategory of the existing `DerivedCategory (ModuleCat R)`; prove this comparison, finite-cone closure and invariance under replacing a projective resolution. For commutative R, realize cochain complexes by the inverse of E5:spectra-comparison's `moduleSpectra_equiv_derived` followed by forgetting HR-modules into its `spectra`. Its unit is the supplied `eilenbergMacLane R`, and its quasi-isomorphism/equivalence detection is the supplied derived-module comparison. Identify the perfect subcategory with the compact HR-modules.
Use Mathlib's `CochainComplex.linearHomComplex R X Y` on bounded projective complexes and DGAInfinity Layers 1 and 5 for the derived tensor–Hom and perfect-envelope adapters; `perfectDerivedHom X Y` is this Hom complex's resolution-independent realization in the shared spectrum category. Degree n is the finite product of `Hom_R(X^i,Y^(i+n))`, with `d(f)=d_Y f−(−1)^n f d_X`. Compare native Koszul-signed composition `TauCeti.dgComp_linearHomComplex` with the supplied realization's mapping-spectrum composition. The API is adjunction with derived tensor, shift compatibility, exactness in either variable, `π_j=Hom_D(X[j],Y)`, and coherent Yoneda composition. For noncommutative R in 6.10.5–6.10.6, its projective DG category and Hom complexes are ℤ-enriched; use the same supplied realization for ℤ and retain the coefficient bimodule and its involution in the duality adapters. No symmetric monoidal structure on left R-modules is assumed there. The perfect model is small after choosing a skeleton; the supplied ambient derived category admits arbitrary sums for Tate coefficients.

(Source: SchlichtingDerived, Example 1.4 and §§1.6–1.8, pp.9–19; Lurie, Higher Algebra, Construction 1.3.1.6 and Proposition 1.3.1.10, pp.81–82, and Theorem 7.1.2.13, pp.1212–1213; CDH I, §4.2, pp.65–73.)
*Needs:* BordismFormalGroups F6.5 (relative localization); EnhancedDerivedSheaves E0.6, E5:abstract.4 / `idemCompletion`, E5:presentability.2 / `spectra`, and E5:spectra-comparison / `eilenbergMacLane`, `moduleSpectra_equiv_derived`, including unit, shift and mapping comparisons; §6.1a `stableMappingSpectrum`; the native DG and weak-equivalence package above; DGAInfinity Layers 1 and 5–7; Mathlib's ordinary derived categories.

**Checks.**

- `RHom_Z(Z,Z)` has Z only in cochain degree zero; `RHom_Z(Z/2,Z)` has Z/2 only in degree one, using the resolution Z→²Z.
- In homotopy indexing this latter complex is H(Z/2)[−1], with `π_(−1)=Z/2` and π₀=0.
- A bounded contractible projective complex is zero in `PerfectDerivedInfinity`; the complex Z→²Z is not. The zero perfect complex has zero mapping spectrum to every object.
- The projective complex R[0] realizes the supplied HR unit; its shift R[1] realizes HR[1]. Dual evaluation for this unit and the composition of two degree-one Hom cochains retain the native Koszul comparisons.

**Derived coefficient lines and duality.** Define `DerivedCoefficientLine R` as an invertible coefficient module M with its involution and bidual-compatible evaluation. For a commutative ring with coincident coefficient actions, M is a rank-one finite projective R-module; the signed integral and Dedekind-domain specializations choose +id or −id. The common carrier and §§6.10.5–6.10.6 retain an arbitrary action-swapping involution σ with σ²=id, together with the coefficient invertibility and bidual coherence. Define `perfectDual M X=RHom_R(X,M)`, prove it remains perfect, and construct the coherent evaluation equivalence X≃D²X. Tensoring M by a line and base changing along a ring map give the expected coefficient changes, retaining the chosen involution. The API supplies form functors, shifted dualities, evaluation on projectives, and compatibility of derived tensor with duality. The general invertible bimodule convention needed by 6.10.5–6.10.6 is the one in CDH I, Definition 4.2.2; its involution swaps the two R actions. Do not substitute a merely self-dual object for an invertible coefficient.

(Source: CDH I, Definitions 4.2.2 and 4.2.4, Lemma 4.2.3 and Remark 4.2.5, p.68; Wall anti-structure examples, p.69.) Needs perfect derived Hom and 6.2 bidual coherence.

**Checks.**

- For M=R with the chosen involution +id, the degree-zero dual of R is R and the bidual sends x to evaluation at x.
- Replacing the involution +1 by −1 changes symmetric to skew-symmetric forms without changing the underlying Hom module; over Q a nondegenerate skew line cannot exist.
- With shifted coefficient R[1], the dual of R is R[1], and the dual of R[1] is R. Duality shift changes the coefficient, independently of the homotopy group being computed.
- For R=M=ℤ/8 with `(a ⊗ b)x=abx`, multiplication `σ(x)=3x` swaps the actions and squares to id, but differs from both +id and −id. The free line has `R ≅ End_R(M)` and bidual evaluation `η_X(x)(f)=3f(x)`; on finite projectives its coherence uses 3²=1. The common coefficient carrier includes this example.

**Poincaré structures and Poincaré objects.** Define `PoincareInfinityCategory` as a small stable infinity category C with a reduced 2-excisive functor `Q:C^op→Sp`. Here 2-excisive means that strongly cocartesian three-cubes go to cartesian cubes. Its cross-effect B(X,Y)=fib(Q(X⊕Y)→Q(X)⊕Q(Y)) is bilinear and is represented by an involutive duality: `B(X,Y)≃Map_C(X,DY)`, with the transposition and bidual coherences. A `PoincareObject` is X with a point q∈Ω∞Q(X) whose associated map X→DX is an equivalence. Its API includes orthogonal sum, pullback of forms, duality-preserving exact functors, isometries, the core of the object category, and Lagrangians with a specified null-homotopy and the resulting cofiber equivalence. Construct isotropic surgery from this data, so that an isotropic map and its null-homotopy determine a cobordant Poincaré object. Nondegeneracy is a condition on the actual map, not the class of its determinant alone. The finitely generated projective degree-zero case over a commutative ring with trivial involution is §6.8's `WallQuadraticForm`; its comparison, which preserves the coefficient involution, whole-module refinements, sums, isometries and actual Lagrangians, is stated with the quadratic structure below.

(Source: CDH I, Definitions 1.1.1, 1.2.1 and 2.1.1, pp.10, 17, 30; CDH III, Proposition 1.1.13 and Remark 1.1.14 with surgery diagram (4), p.14.) Needs 6.1a mapping spectra and the derived dualities above.

**Checks.**

- The zero object with its unique form is Poincaré. On Q in degree zero, the form xy is Poincaré and the zero form is not.
- On Z, the form 2xy is symmetric but not Poincaré: its associated map has cokernel Z/2.
- For X⊕DX the hyperbolic form has the canonical Lagrangian X; specifying only an isotropic subobject of smaller rank does not supply a Lagrangian.

**Symmetric, quadratic and genuine structures.** Define `symmetricPoincareStructure M` by `Q^s_M(X)=B_M(X,X)^(hC₂)` and `quadraticPoincareStructure M` by `Q^q_M(X)=B_M(X,X)_(hC₂)`. The norm gives the symmetrization map. For each m∈Z∪{±∞}, define `genuinePoincareStructure M m` as the pullback of `Q^s_M(X)→Map_R(X,M^(tC₂))` along `Map_R(X,τ_(≥m)M^(tC₂))→Map_R(X,M^(tC₂))`. Here `M^(tC₂)` has the Tate-diagonal R action: multiplication by r acts through the two tensor factors before the Tate diagonal. It is not the naive action obtained by forgetting that diagonal. Construct this action and the equivalence `B_M(X,X)^(tC₂)≃Map_R(X,M^(tC₂))` for perfect X. The API gives the maps as m varies, fiber sequence `Q^q→Q^(≥m)→Map_R(X,τ_(≥m)M^(tC₂))`, the endpoints, and shift comparisons. On projectives in degree zero, m=0,1,2 recovers respectively strict symmetric forms, the image of the norm (even forms), and quadratic refinements. Prove these identifications by evaluating on a free line and on cross-effects, then extending through finite sums, retracts and the derived quadratic extension. If 2 is a unit, Tate coefficients vanish and all these structures agree. Take M=R with the involution ε, a unit with ε²=1. On a finitely generated projective R-module in degree zero, π₀ of the quadratic structure is then the group of pairs (λ,μ) satisfying the conditions of §6.8 apart from nonsingularity, and the Poincaré objects are exactly the forms `WallQuadraticForm R ε`, compatibly with orthogonal sums, isometries and Lagrangians. §6.8's `WallFormation` classes are compared with the odd-degree quadratic L-groups in 6.10a and are not identified with `FormationGroup`.

(Source: CDH I, Lemma 3.2.5 and Construction 3.2.6 and Example 3.2.8, pp.51–53; Remark 4.2.16, pp.70–71; Proposition 4.2.22, p.73.) Needs 6.1a C₂ spectra, perfect derived Hom, and Poincaré cross-effects.

**Checks.**

- Over F₂, the line with b(x,y)=xy is nondegenerate symmetric but admits no quadratic refinement, since the polar form of a quadratic refinement is alternating.
- Over F₂, q(x,y)=xy on F₂² refines the alternating hyperbolic pairing and is nondegenerate. The zero form on F₂² fails nondegeneracy in every flavor.
- On Z the pairing x y is not even, whereas 2xy is even but not unimodular on a line. Over Q norm divided by 2 gives the inverse of symmetrization.

**Stable Grothendieck–Witt, L-theory and localization.** Construct `stableGrothendieckWittSpectrum C Q` by applying §6.1a's `prespectrumToSharedSpectrum` into EnhancedDerivedSheaves E5:presentability.2's `spectra` to the prespectrum with positive spaces `|Pn Q^(j)(C,Q[j])|`. The bonding equivalences come from hermitian additivity; its infinite loop space is Ω|Pn Q(C,Q[1])|. This is additive group completion of the functor Pn, rather than pointwise group completion of each form space. Construct `stableLTheorySpectrum C Q` using `poincareAdConstruction`: in degree n it is the category of diagrams indexed by the opposite poset of nonempty subsets of [n], with the induced limit form. Its Poincaré core is a Kan simplicial space; its realization classifies cobordisms, and shifting Q deloops it. The APIs give form functoriality, orthogonal sums, integer shifts, filtered-colimit compatibility, `L_i(C,Q)=L₀(C,Q[−i])`, and `π_(−i)GW=L₀(C,Q[i])` for i>0. (CDH II, Definitions 4.1.1/4.2.1, Corollaries 4.2.3/4.2.7, pp.97–100; Definition 3.6.10, pp.91–92; Theorem 4.4.2 and Definition 4.4.4, pp.103–105.)

Define `PoincareVerdierSequence` by a stable Verdier sequence A→B→B/A, duality invariance of A, and the quotient quadratic structure. For a quotient object represented by Y, this structure is `colim_(Y→A′)Q_B(fib(Y→A′))`, with A′ in A. Prove `poincareVerdierCompactFormLift`: a map into a quotient object and a form together with a homotopy parametrized by a finite CW space lift after replacing its representative by fib(Y→A′). The filtered formula and compactness first lift the form, then its homotopy. In the ad-construction this supplies hermitian boundary fillers. For a horn, the defect of nondegeneracy lies in the kernel of the quotient and the horn restriction. That intersection is the metabolic category of A with the appropriate shifted form. Its canonical Lagrangian gives relative surgery that kills the defect and preserves the horn and quotient. Thus `poincareAdVerdierKanFibration` makes Pn(ad B)→Pn(ad(B/A)) a Kan fibration with fiber Pn(ad A). Realization and the shift bonding maps prove `stableLVerdierLocalization`. (CDH II, Remark 1.1.7, pp.17–18; Lemma 4.4.3 and complete proof of Theorem 4.4.2, pp.103–105.)

Construct `additiveHermitianBordification F` for an additive spectrum-valued invariant F as `cofib(F(Hyp C)_(hC₂)→F(C,Q))`. Double hyperbolization is induced from the trivial subgroup, so its homotopy orbits map equivalently to F(Hyp C); the cofiber vanishes on hyperbolic categories. Hermitian additivity identifies this vanishing with bordism invariance. The hyperbolic/forgetful adjunction makes every transformation from homotopy orbits to a bordism-invariant functor null, proving the cofiber's universal property. Its API is the universal map, vanishing on metabolic categories, integer-shift delooping, and the reconstruction square over `F(Hyp C)^(hC₂)→F(Hyp C)^(tC₂)`. On GW, hyperbolic additivity identifies F(Hyp C) with K(C). The map GW→L agrees on negative homotopy groups; both bordifications have shift delooping, so this agreement identifies all groups. This proves `stableGWFundamentalSquare`, GW→L over `K^(hC₂)→K^(tC₂)`, and the fiber sequence `K_(hC₂)→GW→L`. The left term is homotopy orbits. Apply `stableKVerdierLocalization` and `stableLVerdierLocalization` to obtain `stableGWVerdierLocalization`. A Karoubi quotient requires its own K₀/cofinality comparison. (CDH II, Lemma 3.5.6, Proposition 3.5.8, pp.87–88; Proposition 3.6.5, Corollary 3.6.7, pp.89–90; Theorem 4.4.11 and Corollaries 4.4.13/4.5.1, pp.106–108.) *Needs:* EnhancedDerivedSheaves E5:presentability.2 / `spectra`; BordismFormalGroups F6.5 (stable quotient and filtered mapping-space formula); §6.1a `prespectrumToSharedSpectrum` and the supplied norm/Tate specializations; §6.1b K-theoretic Verdier localization; the metabolic and hermitian Q-constructions, and Poincaré surgery below.

**Checks.**

- The zero Poincaré category has contractible K, GW and L spectra.
- For the hyperbolic category `C^op×C` with factor-exchange duality, GW≃K(C) and L is zero; its C₂ K-spectrum is induced, so its Tate spectrum is zero.
- For an identity localization the quotient is zero and the fiber map is the identity. For the zero inclusion the quotient is the original category.

**Exact, DG and stable comparisons.** Define `HomotopicallySoundExactCategory` using an exact category with weak equivalences: deflations and weak equivalences form a category of fibrant objects, and, by duality, inflations give cofibrant objects. Include finite limits along deflations, closure of trivial deflations under pullback, path-object factorization, and the dual cylinder conditions. For bounded complexes with pointwise exact structure and quasi-isomorphisms, prove these conditions by mapping cylinders and the long exact homology sequence in the abelian hull. Define `exactDGStableGWComparison` from 6.5 to bounded complexes, then to their stable localization. If mapping complexes are uniquely 2-divisible, prove this is a GW-spectrum equivalence, compatible with shifted dualities. Resolve Poincaré objects over a fixed X through trivial deflations Y↠X, identify the derived mapping-space colimit, and use norm invertibility to commute its sifted colimit with C₂ fixed points. Repeat on each edgewise S-level to obtain a spectrum comparison. This proves the 6.10.1–6.10.2 dg hypotheses have an actual source. It does not identify classical integral GW with `Q^s` at dyadic coefficients.

Define `ExhaustiveWeightStructure` on a stable category by retract-closed halves, connective mapping spectra from the nonpositive half to the nonnegative half, and a fiber sequence Y→X→Z with Y nonpositive and Z[−1] nonnegative. The union of the bounded intervals is C. (HS, Definition 3.1.1, pp.16–17.) Its API includes weight intervals, extension and retract closure, translated structures, heart mapping-spectrum connectivity, and bounded induction.

Define `poincareLinearPart Q X` as `cofib(B_Q(X,X)_(hC₂)→Q(X))`; the map is induced by the quadratic cross-effect. Its API is exactness of this reduced linear functor, naturality for form functors, and the reconstruction square with `B_Q(X,X)^(hC₂)` over its Tate spectrum. For `Q^q` it is zero, for `Q^s` it is the Tate diagonal, and for `Q^(≥m)` it is the truncation `τ_(≥m)` of that diagonal. The underlying R action remains the Tate-diagonal action of the preceding construction. (CDH I, §1.3, the linear part and quadratic reconstruction; HS, §3.2, pp.21–24.)

Define `PoincareWeightDimensionAtLeast d` by `D(C_(≤0))⊂C_(≥d)` and `PoincareWeightDimensionExactly d` by this condition and `D(C_(≥0))⊂C_(≤d)`. The API is the equivalent heart conditions, `B_Q(X,Y)` `d`-connective on heart objects for the lower bound, weight translation changing d by −2p, coefficient shift changing d by p, and opposite duality exchanging lower d with upper −d. With an exhaustive structure, checking `D(X)∈C_[d,d]` on the heart is equivalent to exact dimension d. A weight bound refers to the stated mapping-spectrum connectivity, rather than homological truncation. (HS, Definition 3.2.1, Lemma 3.2.3 and Example 3.2.4, pp.21–23.)

**Checks.**

- The standard weight heart of Perf(Q) consists of finite-dimensional rational vector spaces concentrated in degree zero; Q[1] lies outside it.
- Translating that weight structure by [1] puts Q[1] in its heart and excludes Q.
- The corresponding standard weight structure on the unbounded derived category D(Q) is not exhaustive: `⊕_(n∈Z)Q[n]` belongs to no finite weight interval.
- Quadratic Q has zero linear part; symmetric Q on a projective F₂-line has nonzero Tate coefficients, so it is not the same functor. On a rational line its Tate coefficients vanish.
- On a projective Z-line, the genuine symmetric linear part is `τ_(≥0)HZ^(tC₂)`, connective; the untruncated symmetric Tate spectrum has nonzero negative even groups. These distinguish the truncation index.
- Perf(R) with a coefficient module in degree zero has exact weight dimension zero; coefficient R[1] has dimension one, while translating the weight heart by [1] changes dimension zero to −2. All bounds hold vacuously in the zero category.

Construct `PoincareSurgeryDatum` as a map T→X to a Poincaré object, a path trivializing its pulled-back Q-form, and its resulting isotropic trace X←fib(X→DT)→fib(X→DT)/T. Its API is the functorial surgery equivalence with metabolic objects, reversal of the trace, iterated surgery, and preservation of the numerical connectivity bounds. Define `PoincareCobordismCategory` by the complete Segal space of Poincaré objects in the hermitian twisted-arrow Q-constructions with shifted structure Q[1]. Its objects are Q[1]-Poincaré objects and its morphisms are the corresponding Poincaré cobordism spans; composition is stable pullback. Its API includes the symmetric monoidal orthogonal sum, endomorphisms of zero identified with Q-Poincaré objects, reflection of independent squares, and the GW delooping Ω|Cob(C,Q)|. Define `CobordismConnectivity m p` by m-connectivity of the left boundary maps and p-connectivity of its objects, using the fiber convention of the weight structure. The underlying full/wide subcategories are `Cob^m` and `Cob^(m,p)`, respectively. (HS, §§2.1–2.2, pp.12–16; Definitions 3.2.5–3.2.6, pp.23–24; §4.1, pp.25–29. The Q-coherence and GW delooping use CDH II's hermitian Q-construction.)

**Checks.**

- On the hyperbolic form T⊕DT, its canonical Lagrangian T with the canonical null-homotopy gives zero surgery result; the trace is metabolic.
- The zero surgery datum on X leaves X as result. An isotropic map with no chosen null-homotopy does not give a datum. The symmetric F₂-line has no rank-one Lagrangian or surgery to zero.
- A morphism 0→0 in Cob(C,Q) is a Q-Poincaré object, while an object of Cob(C,Q) has the shifted Q[1]-structure. In exact dimension 2p, a (p+1)-connective Poincaré cobordism object is zero; p-connectivity alone does not force this.

Prove `quadraticCubeTwoFaceReconstruction`: for a stable C, a reduced quadratic `Q:C^op→Sp` and a strongly cocartesian cube `T:[a]^(r+1)→C` with T(0)=0, Q applied to its terminal vertices is strongly two-cartesian. The underlying diagram is left Kan extended from the axes; its Q-values are right Kan extended from faces having at most two axes. For finite-poset diagrams this gives `surgeryDataOneCoskeletal`: at each cobordism nerve degree, forgetting coherent disjoint surgery cubes is relatively one-coskeletal. Prove the cubical Kan-extension criterion by downward induction on the face dimension and then induction on the height of its initial vertex. Use quadraticity to turn the three-dimensional cocartesian faces into cartesian Q-faces, then extend across all higher faces. Fillings in degrees zero and one suffice for a trivial fibration; the numerical surgery bounds, rather than one-coskeletality alone, supply those two fillings. (HS, Theorem 5.2.1, Proposition 5.2.2, Lemma 5.2.3 and Corollary 5.2.4 with complete proof, pp.48–50.)

Define `disjointSurgeryComplex m p` as the semisimplicial category of strongly cocartesian cubes of surgery data, with initial value zero and each axis datum suitable for type (m,p). Its API is insertion/deletion of axes, forgetting the surgery choices, and multiple-surgery functors. Define `splitMiddleSurgeryComplex p` by additionally choosing a backwards splitting of each forward middle-dimensional datum. Its API is the forgetful map, twisted doubling, restriction to the slanted cube `v↦2v−e_(first nonzero coordinate)`, and compatibility with all semisimplicial faces. These definitions concern coherent cubes, not pairwise disjoint subsets of an ordinary category.

Prove `surgeryComplexConnectivity`: if the weight dimension is at least d, 2p<d, p+m≤d, p≤m and the linear part is p-connective on the heart, forgetting disjoint data at each nerve degree is a trivial fibration and `|Cob^(m,p+1)|→|Cob^(m,p)|` is an equivalence. Weight decomposition supplies each initial surgery, and the bilinear connectivity bound supplies disjoint sums of two choices. Strongly cocartesian cubes make the forgetful map 1-coskeletal, so these degree-zero and degree-one fillings supply every boundary. The forward surgery trace gives inverse maps on realizations; adjoining the zero datum proves the required relative inverse. (HS, Theorem 5.2.1, pp.48–50; Propositions 6.1.3 and 6.1.5, pp.52–54; Proposition 6.2.2 and Theorem 6.2.3, pp.55–56.)

Prove `middleSurgeryConnectivity`: in exact dimension 2p with p-connective linear part on the heart, `|Cob^(p,p+1)|→|Cob^(p,p)|` identifies the basepoint component. Two nullcobordant objects have a cobordism whose two boundary maps can both be made p-connective; its boundary fiber is concentrated in weight p and gives surgery. The middle-dimensional data admit splittings because all their filtration terms and quotients lie in the same weight heart, whose fiber sequences split. The split-choice complex is again a trivial fibration. Direct sums alone may fail to kill the object; instead double each independent cobordism square and replace its reflected pieces through the chosen splittings. The twisted doubled cube is forward, and restricting to the slanted cube has zero surgery result at every noninitial vertex. The section and zero-datum argument then prove precisely the basepoint-component assertion. (HS, Lemma 6.3.1 and Proposition 6.3.2, pp.57–58; Definitions 6.4.2 and 6.4.5, Lemma 6.4.3, Proposition 6.4.6 and Lemma 6.4.8, pp.59–63; Theorem 6.4.1, pp.58–63.)

Prove `morphismSurgeryConnectivity`: `|Cob^(m+1)|→|Cob^m|` is an equivalence for 2m+1≤d. Build the analogous complex of two-stage boundary surgery data, factor each trace into forward/backward cobordisms, and reflect its independent square. The resulting diagram is indexed by `H^(r+1)`, `H=[1]∪_{1}[1]`; its subdiagram having at least one second initial vertex lies in `Cob^(m+1)`. Both index-poset realizations are contractible, so their evaluation maps and the zero-data section give an inverse. Exhaustiveness lets the object and morphism bounds descend without bound; realizations commute with these filtered unions. For exact dimension zero and connective Q on the heart, its connective linear part permits the middle theorem with p=0. `Cob^(0,1)` has only the zero object, with endomorphism monoid the heart Poincaré objects. Looping its classifying space proves `weightHeartGWComparison`. (HS, Proposition 7.1.5, pp.65–66; Theorem 7.2.1 and proof through Lemma 7.2.4, pp.67–68; Theorem 8.1.1 and Corollary 8.1.2, pp.69–70.)

**Checks.**

- The all-zero cube lies in every disjoint surgery complex and forgets to the zero cobordism; inserting a zero axis preserves its surgery result.
- In the two-term matrix control, the identity on Q² has determinant 1, whereas [[1,1],[1,1]] has determinant 0 and kernel vector (1,−1). Both diagonal singleton blocks are invertible. Their cones vanish individually, but the combined matrix cone has one-dimensional kernel and cokernel. Thus singleton surgery results cannot establish a combined result without checking the off-diagonal coherence; this is the obligation the twisted-double construction addresses.
- At d=p=m=0 the strict inequality 2p<d fails, so the below-middle theorem cannot be applied. The split-middle theorem applies only on the nullcobordant component. The nonzero symmetric rational line has nonzero Witt class and is excluded from that component; the hyperbolic plane is included.

For the integral classical comparison, if D preserves its heart and Q takes connective values there, prove `weightHeartGWComparison`: group completion of the core of heart Poincaré objects is Ω∞GW(C,Q). The proof uses parametrized surgery: on finite simplicial families, iteratively remove the highest and lowest weights with chosen surgery data; the complexes of compatible choices are contractible and group completion accounts for hyperbolic stabilization. The heart of Perf(R) is finite projective modules. Applied to `Q^(≥0)`, `Q^(≥1)`, `Q^(≥2)`, this identifies classical symmetric, even and quadratic GW with the connective covers of the corresponding genuine spectra. For a Dedekind ring, the further symmetric comparison is `τ_(≥0)GW^gs≃τ_(≥0)GW^s`; for quadratic theory the corresponding comparison with symmetric GW begins at degree four. State these ranges instead of claiming all-flavor integral equivalence.

(Source: CDH II, Example B.2.1, Proposition B.2.2 and Corollaries B.2.3–B.2.4, pp.143–146; Hebestreit–Steimle, arXiv:2103.13911v5, Definition 3.1.1, pp.16–17, Theorem B, pp.4–5 and Corollary 8.1.2, pp.69–70; CDH III, Corollary 1.3.15, p.32.) Needs 6.1 group completion, 6.1a, DG duality, Poincaré surgery, and the genuine structures above.

**Checks.**

- On Perf(Q), norm/2 identifies symmetric and quadratic structures and the classical/stable comparison is compatible with every shift.
- The heart of Perf(Z) is projectives, not all finite modules: Z/2 belongs to Perf(Z) but not its weight heart. The bounded t-structure heart is a different notion.
- The F₂ symmetric line is detected by `Q^(≥0)`, while its absent quadratic refinement prevents its use in `Q^(≥2)`. Removing the 2-unit hypothesis from the exact-to`-Q^s` comparison would conflate these examples.

**Residue coefficient and symmetric dévissage.** For a nonzero prime ideal p of a Dedekind domain R and a line M, define `residueDualizingModule R p M` as `coker(Hom_R(R,M)→Hom_R(p,M))`, where the map is restriction. Prove it is a one-dimensional R/p-module and canonically `p^(−1)M/M`. The projective resolution p→R of R/p computes `RHom_R(R/p,M)` as this module in cochain degree one, hence as the coefficient shifted by −1. Construct its induced involution and evaluation duality; choosing a local generator of p identifies it with M/pM, with a unit change on changing the generator. Its API includes the canonical quotient map, residue scalar action, projective-resolution independence and the ramified base-change map. On perfect torsion complexes with support in a set S of primes, `RHom_R(−,M)[1]` preserves the finite-length heart.

Prove `symmetricHeartLTheory`: when duality interchanges the halves of a t-structure and every object has finite amplitude, symmetric `L_(4j)`, `L_(4j+2)` are the Witt groups of the heart with respectively its original and negated bidual identification, and the odd groups vanish. Truncation and isotropic surgery reduce objects and Lagrangians to the stated heart ranges. Prove finite-length Witt dévissage by successive isotropic reductions along socle submodules and their annihilators; the surviving simple constituents have their residue coefficient duality. Together with ordinary K-theory of the heart and finite-length K-dévis­sage, the fundamental square gives `symmetricResidueDevissage`: the sum of the residue-field GW spectra is equivalent to GW of perfect torsion complexes. The residue pushforward is fully faithful on the simple heart, not on all derived mapping spectra. Obtain 6.9.3 by applying stable localization to this torsion category and `Perf(R)→Perf(R_S)`.

(Source: CDH III, Lemma 2.2.2, p.37; Theorem 2.2.4 and Corollary 2.2.5, pp.38–39; Corollary 1.3.8 and its proof, p.30.) Needs derived Hom, symmetric Poincaré structures, stable localization and the ordinary finite-length K inputs of 6.1b. The proof must supply those K inputs at the category-of-the-heart level, beyond exact-category filtering.

**Checks.**

- For R=Z,p=(2),M=Z, the quotient Hom(2Z,Z)/res Hom(Z,Z) has two elements; for p=(3) it has three. In both cases RHom has no degree-zero cohomology.
- For M=0 the quotient is zero; this example fails the coefficient-line hypothesis and must not be used to infer a rank-one residue coefficient.
- Under Z→Z[i] at the prime (1+i), the canonical boundary/base-change comparison has ramification multiplicity two on K₀ and zero on symmetric L₀ over the characteristic-two residue field. Replacing it by the identity would give the wrong localization map.

### 6.9 Localisation for Dedekind rings

6.9.1. For a Dedekind domain R, nonzero prime p and coefficient line M, prove `RHom_R(R/p,M)≃``residueDualizingModule R p M`[−1], using the canonical quotient constructed in 6.8a. Its R/p-module structure and involution are retained. A uniformizer identifies the unshifted line with M/pM, with the corresponding unit transformation under a different uniformizer. This choice is not natural under arbitrary ramified base change. (Source: CDH III, Lemma 2.2.2, p.37.) Needs 6.8a perfect derived Hom, residue duality and symmetric Poincaré structures.

**Checks.**

- Over Z at (2), cochain H¹ is Z/2 and H⁰ is zero; at (3), H¹ is Z/3. The spectrum coefficient shift is −1 in both cases.
- Over a DVR, replacing a uniformizer π by uπ changes the chosen residue-line identification by a unit, while the canonical derived coefficient is unchanged.
- For Z→Z[i] at (1+i), 2 has valuation two and is not a uniformizer; the ramified comparison cannot be the naive residue-field identity.

6.9.2. Define `torsionPerfectCategory R S` as the full stable subcategory of perfect R-complexes whose cohomology is supported on a set S of nonzero primes. Define `R_S` inside the fraction field by nonnegative valuations at primes outside S; it need not be obtained by inverting a multiplicative subset. The API is kernel identification for derived tensor with `R_S`, closure under truncation and duality, finite-support decompositions, and the Verdier quotient equivalence with `Perf(R_S)`. Prove `R_S` is the filtered union of inverse fractional ideals supported on S, hence flat with `R_S⊗_R R_S≃R_S`. Their quotients by R generate the fiber by perfect torsion complexes. Surjectivity `Pic(R)→Pic(R_S)`, through divisor classes, supplies the K₀ control needed for the full perfect quotient. With the symmetric coefficient M[1], its finite-length heart has duality `Hom_R(−,M_S/M)`. Prove the shifted identification by the exact sequence `0→M→M_S→M_S/M→0`. This is the stable localization of 6.8a, not an application of exact strong Hom-duality on all finite R-modules; `Hom_R(torsion,M)` alone would be zero. (Source: CDH III, Lemma 2.1.2, Proposition 2.1.3 and Lemma 2.1.4, pp.33–35.)

**Checks.**

- S empty gives `R_S=R` and the zero torsion category. S all nonzero primes gives the fraction field and all finite torsion perfect complexes.
- Over Z with S={(2)}, `R_S=Z[1/2]`, Z/4 is in the kernel, and Z/3 is not.
- With M=Z, the heart dual of Z/2 is `Hom_Z(Z/2,Z[1/2]/Z)≃Z/2`; `Hom_Z(Z/2,Z)=0` is the wrong duality.

6.9.3. For R,M,S as above and every duality shift r, prove the canonical fiber sequence `⊕_(p∈S)GW(R/p;Q^s_(RHom_R(R/p,M))[r])→GW(R;Q^s_M[r])→GW(R_S;Q^s_(M_S)[r])`. A uniformizer replaces the left coefficient by (M/pM)[r−1]. Construct the left map by residue restriction of scalars with its right-adjoint coefficient; then apply 6.8a symmetric residue dévissage to 6.9.2. No 2-unit assumption is imposed. The quadratic variant does not follow at dyadic primes. (Source: CDH III, Theorem 2.2.4, Corollary 2.2.5 and Remark 2.2.6, pp.38–39.) Needs all the derived, Poincaré, dévissage and stable-localization constructions of 6.8a, with the residue coefficient of 6.9.1.

**Checks.**

- S empty gives the identity map and zero fiber; one prime gives its single residue spectrum.
- The coefficient shift is r−1 after a uniformizer choice. It does not shift the right-hand spectrum's homotopy-group index.
- Under the ramified map Z→Z[i] at two, the K-boundary comparison has multiplicity two and the symmetric L-boundary comparison in characteristic two is zero. The quadratic localization statement fails there without a different theorem.

### 6.10 Periodicity and finite-field comparisons

6.10.1. For a small dg category A with weak equivalences and duality over a commutative base in which 2 is invertible, construct the exact triangle `GW^[r](A) → K(A) → GW^[r+1](A) → ΣGW^[r](A)`, with forgetful, hyperbolic and cup-product-with-η maps. Here K is the connective Waldhausen spectrum; GW is Schlichting's dg spectrum, whose negative groups are triangular Witt groups. Replacing K by a nonconnective spectrum requires a separate localization theorem. Pass to the pretriangulated hull before applying the following constructions; the hull comparison preserves the spectra.

Construct `dgArrowCategory A` with the arrow-reversing duality, the identity-arrow inclusion I, and the cone form functor to the once-shifted duality. Define v to be the arrow morphisms whose cones are weak equivalences. Prove `dgConeGW_fibration` by the change-of-weak-equivalences theorem at every iterated hermitian R-construction level. The v-acyclic arrows are weak-equivalence arrows: evaluation at their source is an inverse to I, with comparison (1,f) and duality compatibility f*. The cone functor identifies the v-localization with A[1]: its inverse sends X to 0→X, and the comparison factors through `Cone(id_X)→Cone(f)`. These functors and natural weak equivalences produce the cartesian square with a contractible acyclic corner, hence its fibre sequence. The 2-invertibility hypothesis enters the change-of-weak-equivalences theorem; it is not inferred from the existence of cones.

Prove `dgArrowGW_hyperbolic`: send f:A₀→A₁ to (A₀,A₁*) in the hyperbolic category A×Aᵒᵖ; its inverse sends a pair to the zero arrow. Hermitian additivity for the conflation (0→A₁)→f→(A₀→0) identifies their composite with the identity on GW. The hyperbolic R-construction identifies the resulting spectrum with K(A). Under this equivalence I becomes forgetful and Cone becomes hyperbolic composed with the shift, which acts by −1 on K. Multiplicativity of the cone square identifies its connecting map with −η, where η is minus the boundary of the unit form. Changing both signs gives the displayed triangle. This construction supplies its maps and exactness, rather than storing exactness as a field of an unspecified spectrum.
(Source: Schlichting2017, Proposition 4.9, Lemma 4.10 and Corollary 4.11, pp.47–49; Proposition 5.6, pp.53–54; Theorem 6.1 and proof, pp.57–58.)
*Needs:* 6.8a dg duality, mapping cones and dg/exact comparisons; 6.5 hermitian additivity and change of weak equivalences; 6.1 iterated Waldhausen constructions; 6.1a spectra.
**Checks.**

- For the zero dg category all three spectra are contractible; the triangle has zero boundary.
- On finite-dimensional vector spaces over Q, forgetting a rank-one symmetric form gives rank 1, whereas the hyperbolic image of the rank-one K-class has underlying rank 2. Interchanging the two maps fails this test.
- `Cone(id_X)` is acyclic but Cone(0→X) is X; identifying both with an acyclic object destroys the cone-localization inverse. The resulting boundary has the sign fixed by η=−∂⟨1⟩.

6.10.2. Under the hypotheses of 6.10.1, define εU as fib(K→εGW) and εV as fib(εGW→K), for ε=±1. Prove −εV≃ΩεU and `GW^[r+4]≃GW^[r]`, with homotopy degree unchanged. The first triangle identifies εU with `εGW^[−1]` and εV with `ΩεGW^[1]`. Tensoring with the symmetric coefficient line in degree one, whose square lies in degree two with negative bidual map, identifies (A[−1],can) with (A[1],−can). This gives the U/V equivalence. Applying this sign-changing equivalence twice gives the four-shift comparison. Construct its inverse with the oppositely shifted line; its evaluation maps and tensor associativity give the inverse identities and naturality under dg form functors.
(Source: Schlichting, Theorem 6.2 and proof, p.58; the shifted coefficient-line conventions are in §1.10–1.11 and §1.35.)
*Needs:* 6.10.1, 6.8a shifted dg duality and coefficient lines.
**Checks.**

- Over Q a degree-zero rank-one symmetric space has a nonzero rank class. It does not become an alternating line under an unshifted identification: a nondegenerate alternating line is impossible.
- A two-shift reverses the bidual sign; a four-shift restores it. The coefficient-line equivalences keep πᵢ fixed, rather than comparing πᵢ with πᵢ₊₄.
- In characteristic two the dg cones and duality signs still make sense, but the 2-invertibility hypothesis of the Bott argument fails. This theorem supplies no comparison there.

**Number-field virtual cohomological dimension.** Use `cd_p` from ProfiniteCohomology Layer 11, which is Tau Ceti's `TauCeti.cohomologicalDimensionAt`, and the absolute Galois group of a field; define `virtualTwoCohomologicalDimension K` to be `cd₂(G_(K(i)))`, where i²=−1. This definition includes the case that i already belongs to K. Its API is independence of the chosen root and separable closure, invariance under field isomorphism, and the bound under finite extensions. Prove `numberField_virtual_cd_two_le`: for a number field K, this invariant is at most two. Prove the corresponding bound for a finite field of odd characteristic (at most one); characteristic two is excluded from the later comparison, irrespective of its Galois cohomological dimension. The arithmetic input is `globalHighDegreeRestriction`: for a number field K, a finite discrete `G_K`-module A and r≥3, the product of the localisation maps `Hʳ(K,A)→∏_(v real) Hʳ(K_v,A)` is bijective. Here positive-degree ordinary and Tate cohomology at a real place agree. No real place survives in K(i), so Hʳ(K(i),A)=0 for every r≥3 and every finite 2-primary A. Tau Ceti's `TauCeti.cohomologicalDimensionAt_le_iff_forall_finite`, which detects `cd_p` on finite p-primary coefficients in every degree above n, turns this into `numberField_virtual_cd_two_le`; checking only the trivial coefficient F₂ would not suffice.

Both statements are taken from ArithmeticGaloisDuality with S the set of all places; no Ext, idèle or local duality is proved here. For this S, `K_S=K^s` and `G_(K,S)` is Mathlib's `Field.absoluteGaloisGroup K` (R02.3.1); `R_(K,S)=K`, so every finite A has order a unit; and the direct sum over the finitely many real places is the product. `globalHighDegreeRestriction` is then part (c) of R02.4.3, *Poitou–Tate duality and the nine-term exact sequence*, with R02.3.1's localisation maps at the real places and their change-of-embedding compatibility; no second restriction map is constructed. `numberField_virtual_cd_two_le` is the totally imaginary case of R02.4.4, *Cohomological dimension of `G_{K,S}`*, for K(i) and ℓ=2. In the supplier's proof, the Ext sequence of units, idèles and idèle classes with coefficient `A^D=Hom(A,(K^s)^×)` gives the isomorphisms only for r≥4. In degree three it reads `P²(K,A)→H⁰(K,A^D)ᵛ→H³(K,A)→P³(K,A)→0`, and injectivity of the restriction uses that the first map is onto, being dual to the injective localisation `H⁰(K,A^D)→P⁰(K,A^D)`. Vanishing of the negative-degree terms does not give this step.
(Source: Milne, *Arithmetic Duality Theorems*, second edition, I, Theorem 4.10(c), pp.56–57, and its proof, p.61, which obtains the isomorphisms for r≥4 and the degree-three surjectivity separately; supplied by ArithmeticGaloisDuality R02.4.3(c) and R02.4.4. For the finite-field Galois group use ProfiniteCohomology Layers 4 and 11, with its computed `cd_p` of the procyclic group.)
*Needs:* ArithmeticGaloisDuality R02.3.1 (*The Galois group `G_{K,S}` of the maximal extension unramified outside S*; *Localisation maps and the modified local groups*), R02.4.3(c) and R02.4.4; ProfiniteCohomology Layers 4 and 11; Tau Ceti `TauCeti.cohomologicalDimensionAt` and `TauCeti.cohomologicalDimensionAt_le_iff_forall_finite`.
**Checks.**

- K=Q(i) has no real embeddings; adjoining i changes neither its field nor the bound. K=Q still has a real place before adjoining i: Hʳ(R,F₂)=F₂ for every r≥0, so ordinary `cd₂(G_Q)` is not a substitute for the virtual invariant.
- For F₃ the absolute Galois group is procyclic and cd₂=1. Its quadratic extension F₉ still has cd₂=1, so the operation need not decrease the dimension strictly.
- The zero coefficient has zero positive-degree cohomology. For a real place, trivial action on Z/2 and Z/4 gives positive-degree C₂ cohomology of order two in both cases; inverting two kills these groups. Testing only the zero module would miss the obstruction.
- K=Q, A=Z/2, r=3: `globalHighDegreeRestriction` makes the restriction H³(Q,Z/2)→H³(R,Z/2)=Z/2 an isomorphism, so the real factor survives; for K=Q(i) it gives H³(Q(i),Z/2)=0. The comparison is this restriction map, not an abstract isomorphism of groups.
- K=Q(i), `A=Z/2: A^D=μ₂` lies in Q(i), so `H⁰(Q(i),A^D)ᵛ=Z/2` is nonzero. It sits between P²(Q(i),Z/2) and H³(Q(i),Z/2) in the supplier's Ext sequence, so H³(Q(i),Z/2)=0 rests on the surjectivity of P²(Q(i),Z/2)→Z/2 and cannot be obtained by deleting that term.

**Finite even residue fields.** Prove `finiteEvenFieldHomotopyLimit`: for `q=2^e` with e≥1, an invertible coefficient line with its involution, and every integer shift r, `GW(F_q;Q^s_M[r])→K(F_q;Q^s_M[r])^{hC₂}` is an integral spectrum equivalence. Trivialize the line only after retaining its evaluation and shift. The fundamental square of 6.8a reduces the assertion to `L→K^{tC₂}`. Symmetric L-theory of a perfect characteristic-two field is two-periodic, with L₀=F₂ generated by the bilinear line ⟨1⟩ and L₁=0. The metabolic shift equivalence reduces all r to zero. The remaining ordinary K input is `finiteFieldKGroups`: `K₀(F_q)=Z`, `K_(2j)(F_q)=0` and `K_(2j−1)(F_q)=Z/(q^j−1)`, j≥1. For even q its positive groups have odd order; rank gives an equivariant 2-adic equivalence K→HZ. Tate of HZ has F₂ in even degrees and zero in odd degrees. The line maps to rank one, so `L₀→π₀K^{tC₂}` is the identity on F₂; periodicity proves the equivalence. This proof uses the odd-order calculation, not an assertion that every positive K-group is zero. (Source: CDH III, Proposition 3.1.4 and complete proof, pp.50–51; the ordinary input is Quillen, *On the cohomology and K-theory of the general linear groups over a finite field*, Ann. of Math. 96 (1972), 552–586.) *Needs:* 6.1a, 6.1b, 6.8a and `finiteFieldKGroups` from GeneralAlgebraicKTheory §13.8c through the aliases below.

**Checks.**

- For F₂, the symmetric bilinear line has Witt class 1∈F₂ and rank 1 modulo two. Replacing symmetric bilinear forms by alternating forms deletes this generator.
- K₁(F₄)=Z/3, while K₂(F₄)=0. Completion kills the former; vanishing of the former before completion would be false.
- For shift −1 the action on K₀ is the sign action. `HZ(−1)^{hC₂}` has π₀=0 and no positive groups, although its negative derived groups need not vanish. A shift-free residue term would falsely leave an invariant rank class.

**Finite-field K-groups.** Use `finiteFieldKGroups` as the alias of GeneralAlgebraicKTheory §13.8c's theorem: for a finite field `F_q`, `q=p^ν`, `K₀(F_q)=Z` by rank and, for j≥1, `K_(2j)(F_q)=0` and `K_(2j−1)(F_q)=Z/(q^j−1)`. Here `K_n` is 6.1's `exactKGroup` of finite projective `F_q`-modules, transported through §6.1.7. The four interfaces below fix the ordinary imports and the additional consumer comparisons.

1. `plusConstructionComparison` uses GeneralAlgebraicKTheory §§1.5 and 3.12's acyclic plus map and stable-GL plus/Q equivalence. For an associative unital ring R, let BGL(R) be the connected CW realization of the stable group and E(R) its perfect elementary subgroup. The supplied pointed map `f:BGL(R)→BGL(R)⁺` is surjective on π₁ with kernel E(R), and preserves homology with every local coefficient system on its target; equivalently, its homotopy fibre is integrally acyclic. Existence and uniqueness under BGL(R) are supplied. Compare the supplied zero-component H-equivalence with the native right-projective category of §6.1.7, retaining `π_n(BGL(R)⁺) ≅ exactKGroup (P(R)) n`, n≥1. Component translations give `K₀(R) × BGL(R)⁺ ≃ Ω|N(quillenQ (P(R)))|`; naturality uses the projective model and zero-component comparison. Retain ring maps, block stabilization, opposite rings, Morita and π₁/π₂ under §6.1.7's convention adapters.
   - The arbitrary-target factorization and the H-space recognition are aliases of StableHomotopyKTheory's statements with the supplied plus map f. For a pointed map `g:BGL(R)→W` into a space of CW type whose π₁-map kills E(R), the map `h:BGL(R)⁺→W`, unique up to homotopy with `g≃h∘f`, is §4.14's ring specialization of §3.25 `IsPlusConstruction.lift` when W is connected, extended to disconnected W by §3.25's basepoint-component clause. If W is moreover an H-space and g an integral homology isomorphism, so that W is connected, §3.28 makes g acyclic and h a homotopy equivalence under BGL(R); its abelian-target hypothesis holds because §4.14 makes `BGL(R)⁺` a path-connected H-space, abelian by §3.15. Section 6.1.7 and the supplier's §4.15 transport both statements to the right-projective convention, retaining the factorization homotopy, the quotient on π₁, ring maps, stabilization and opposite rings. Ordinary integral homology alone does not characterize a plus map into an arbitrary target; the last Check below shows why §3.28 needs an H-space target.
2. `bottAdamsOperations` is the convention adapter between GeneralAlgebraicKTheory §13.8a's represented KU, BU and Adams maps and TopologicalKTheory T1.6, T2.3/T5 and T4.7–T4.8. Compare the connected rank-zero BU and full `Z×BU`, and identify the chosen π₂(BU) generator with `β=[L]−1` using the tautological line and ordered S²/right-suspension convention. The supplied CW theory gives `KU⁰(X)=[X,Z×BU]`, reduced `KU⁰(X)=[X,BU]` for pointed connected X, and the telescope sequence `0→lim¹ KU^(r−1)(X_n)→KU^r(tel X_n)→lim KU^r(X_n)→0`. Retain the supplied based H-maps `ψ^k`, k≥1, their addition/composition homotopies and their action by `k^i` on `π_(2i)(BU)=Z`, generated by the i-fold exterior Bott class; the odd sphere groups vanish. Compare products, relative maps and the degree-zero Milnor sequence, including its lim¹ term. These are comparisons with the supplied ordinary construction.
3. `brauerLift` aliases GeneralAlgebraicKTheory §13.8b's `finiteField_brauerLift`: choose an embedding of the multiplicative group of an algebraic closure of `F_q` into `ℂ^×`; standard-minus-trivial Brauer characters give the rank-zero maps `BGL_n(F_q)→BU`. Retain their stabilization homotopies, the finite-group KU completion comparison, the resulting vanishing of `lim¹ KU¹(BGL_n(F_q))`, and the supplied Frobenius homotopy `ψ^qρ≃ρ`. Transport the plus descent and the map to the homotopy fibre of `ψ^q−1`, with their homotopies, to the same BU as in milestone 2.
4. `brauerLift_homotopyEquivalence` aliases GeneralAlgebraicKTheory §13.8b's equivalence `BGL(F_q)⁺≃fib(ψ^q−1:BU→BU)`. Its ordinary proof supplies both the nondefining-prime finite-GL cohomology calculation and defining-prime stable vanishing, rational acyclicity and H-space recognition. Transport this equivalence and its fibre sequence under milestones 1–3. The supplied action by `q^i−1` on `π_(2i)(BU)` gives `finiteFieldKGroups`; the hermitian comparisons consume these ordinary groups without constructing another Brauer lift.

Consumers of `finiteFieldKGroups`: `finiteEvenFieldHomotopyLimit` and 6.10.4.
(Source: Quillen 1972; Weibel, *The K-book*, author-hosted Chapter IV, Definition 1.1, p.2, Definitions 1.4 and 1.4.1, pp.4–5, Theorem 1.5 and Lemma 1.6, p.5, Theorem 1.8 and Remark 1.8.1, p.6, Theorem 1.12 and Corollary 1.13, p.10, Exercises 1.3 and 1.4, p.14, and Corollary 7.2, p.62; Chapter II, §4.4, Proposition 4.4 and Example 4.4.1, pp.93–94, for Adams operations and their sphere action; Atiyah 1961, Lemma 4.6, p.37, and Theorem 7.2 with Corollary 7.3, p.46.)
*Needs:* GeneralAlgebraicKTheory §§1.5, 3.12 and 13.8a–13.8c for the ordinary plus/Q and finite-field constructions; TopologicalKTheory T1.6, T2.3/T5 and T4.7–T4.8 for the classifier, Bott and Adams convention comparison; StableHomotopyKTheory §§3.15, 3.25, 3.28 and 4.14 for the factorization and H-space recognition; §6.1's aliases and §6.1.7's right-projective/common-spectrum adapter; AlgebraicKTheory A0–A2 and A5's matrix/Steinberg constructions for the low-degree comparison. The ordinary plus/Q construction precedes the finite-field result and the hermitian applications.
**Checks.**

- K₁(F₂)=0 and K₃(F₂)=Z/3, from q−1=1 and q²−1=3.
- K₁(F₄)=Z/3, the unit group `F₄^×`, while K₂(F₄)=0: the even groups vanish although the unit group is nontrivial.
- K₁(F₃)=Z/2 has even order; the odd order of the positive groups used by `finiteEvenFieldHomotopyLimit` needs q even.
- On S² the supplier's β corresponds to the chosen π₂(BU) generator and `ψ^k(β)=kβ`; on S⁴ the exterior Bott generator is multiplied by k². A generator comparison only in degree two does not establish all Adams eigenvalues.
- S⁰ has two components: its full KU⁰ is Z⊕Z and its basepoint-reduced group is Z. Maps S⁰→BU carry no rank data, so the connected-space formula for reduced KU⁰ cannot be applied to it.
- BGL₁(F₃)=BC₂ has the infinite CW model RP∞, whereas BGL₁(F₂) is a point. KU¹ of either is zero by the completion theorem, which applies to every finite `GL_n(F_q)`; the stabilization telescope's lim¹ obstruction therefore vanishes. Compact-space Bott periodicity alone supplies neither comparison.
- Over F₃, K₁=Z/2 is generated by t=[−1]. Wedge a 2-sphere onto BGL(F₃)⁺ and attach a 3-cell along (t−2)ι∈π₂. The cell boundary augments to −1, so π₁ and integral homology are unchanged. The universal cover, however, acquires H₂=Z[t]/(t²−1,t−2)=Z/3, so π₂=Z/3≠K₂(F₃)=0. Homology with coefficients in Z[K₁(F₃)] detects the difference, so the composite from BGL(F₃) has kernel E(F₃) on π₁ and is an integral homology isomorphism, yet fails the local-coefficient condition and is not a plus construction. By the supplied H-space recognition theorem this target therefore admits no H-space structure.

6.10.4. Prove that for a Dedekind ring R with number-field fraction field and epsilon=±1, `GW^s(R;epsilon)→GW^s(R[1/2];epsilon)` is a 2-local equivalence on connected covers, hence in strictly positive homotopy degrees, and is injective in degree zero.
The fiber is the finite sum of residue GW spectra with shift −1. The finite-even-field equivalence identifies these with K homotopy fixed points. Rank identifies their 2-local form with `HZ_(2)` carrying the sign action: its fixed rank group is zero and its positive homotopy groups vanish. Thus the fiber is strictly negative after localization, which gives an isomorphism in positive degrees and an injection in degree zero. A degree-zero isomorphism is not asserted. 2-local equivalence is distinct from the preceding 2-adic homotopy-limit comparison.
(Source: CDHIII2026v4, Proposition 3.1.11 and proof, physical p.53.)
*Needs:* 6.9.3, `finiteEvenFieldHomotopyLimit`, and `finiteFieldKGroups`.
**Checks.**

- The map on π₀ is injective; it need not be surjective.
- The theorem compares R with R[1/2], not GW with ordinary K without duality.
- For R=Z[1/2] the map is an identity; for R=Z the residue term uses the sign action, whose invariant subgroup in `Z_(2)` is zero. A trivial action would give the wrong degree-zero fiber.

### 6.10a Integral L-theory inputs

These inputs precede 6.10.5–6.10.6 and 6.11.10. Coefficients are Z with trivial involution and positive symmetric sign unless stated otherwise. Lq and Ls denote the periodic quadratic and symmetric spectra of §6.8a; Lgq and Lgs use `Q^(≥2)` and `Q^(≥0)`.

**Integral genuine-to-periodic ranges.** Prove `integralLTheoryComparisonRanges`: the canonical square Lq(Z)→Lgq(Z)→Ls(Z), with its other factorization through Lgs(Z), commutes with symmetrization. The map Lq→Lgq is an isomorphism on `π_i` for i≤1, Lq→Lgs for i≤−3, Lgq→Ls for i≥2, and Lgs→Ls for i≥−2. Supply the maps on Poincaré objects and Lagrangians, not just abstract group isomorphisms. For the first two ranges use m-quadratic surgery; for the last two use r-symmetric surgery and coherence/global dimension one of Z. Tate cohomology of the trivial Z-line vanishes in odd degrees, so `Q^(≥2)=Q^(≥1)` is 1-symmetric and `Q^(≥0)=Q^(≥−1)` is 3-symmetric. Corollary 1.3.9 then gives the sharper upper ranges needed here. The sign-change/double-suspension comparisons preserve the symmetrization map.
(Source: CDH III, Example 1.1.4, p.12; Corollary 1.2.12, pp.18–19; Corollary 1.3.9, p.30; Remark 1.3.16, p.32; Lemma 3.2.7, p.58, and Remark R.4 and Proposition R.6, pp.8–9.)
*Needs:* 6.8a genuine structures, derived duality, Poincaré surgery, and L-spectra; 6.1a homotopy groups. The finite-amplitude surgery proof here establishes these L-comparisons independently of `weightHeartGWComparison` and 6.10.6.
**Checks.**

- At i=−2, `Lq_i(Z)=Z/2` whereas `Lgs_i(Z)=0`; the lower Lq→Lgs isomorphism stops at −3.
- At i=0, Lgq→Lgs is multiplication by eight; an integral equivalence between these spectra would fail already here.
- At i=2 both genuine spectra map isomorphically to Ls₂(Z)=0. The improved ranges use the trivial Z-line's odd Tate vanishing; the unqualified Dedekind-ring ranges of Corollary 1.3.14 alone do not give them.

**Integral groups and invariant maps.** Prove `integralLTheoryCalculations`, with named invariant maps and representatives: for every i∈Z, the periodic `Ls_i(Z)` are Z, Z/2, 0, 0 in residues 0,1,2,3 modulo four; the periodic `Lq_i(Z)` are Z, 0, Z/2, 0. The Z-invariants are ordinary signature for Ls and signature divided by eight for Lq; the quadratic two-group is Arf, and the symmetric degree-one two-group is the de Rham invariant, the parity of the number of cyclic 2-primary factors of the associated nonsingular skew-symmetric torsion linking form. Construct this linking form from the odd-dimensional symmetric complex, and prove that the invariant is additive, bordism invariant and detects the remaining order-two class. Symmetrization is multiplication by eight in residue zero and zero in the other residues. Identify Lgq₀→Lgs₀ with the same map, Lgs₁=Z/2, `Lgs_(−2)=0` and `Lgq_(−2)=Z/2` using the preceding canonical comparisons.

Construct the comparison from §6.8's `wallLGroup n` to `Lq_n(Z)` for n≥0: send a form or formation, with ε=(−1)^q for n=2q or n=2q+1, to its Poincaré complex, identify hyperbolic forms and elementary formations with nullcobordant objects, and prove the inverse by finite-projective surgery. Over Z finite projectives are free; quadratic four-periodicity transports `wallFormGroupSignature`, `wallFormGroupArf` and `wallFormationGroup_eq_zero` to all integer degrees, with the E₈ and Arf normalizations of §6.8. The symmetric calculation is owned here: compare finite-projective symmetric Poincaré complexes and their cobordisms with Ranicki's short-complex groups in nonnegative degrees; prove the integral signature/de Rham calculation and the low genuine groups using that presentation and its even-complex shift comparison. For the negative periodic quadratic degrees use the quadratic periodicity, not symmetric residue dévissage at two.
(Source: CDH III, Theorem 1.2.22 and proof, pp.21–23; Corollary 1.3.14 and Remark 1.3.16, pp.31–32; Example 2.3.13, p.46; Lemma 3.2.7, p.58; Ranicki, *Exact sequences in the algebraic theory of surgery* (1981), §4.3, pp.418–420, Proposition 4.3.1 and its proof; Wall, Chapters 5–6 and §13A, for the form and formation presentation.)
*Needs:* 6.8a L-spectra and finite-projective surgery, `integralLTheoryComparisonRanges`, and §6.8 `wallLGroup`, `wallFormGroupSignature`, `wallFormGroupArf` and `wallFormationGroup_eq_zero`. This calculation is independent of 6.10.6.
**Checks.**

- The positive E₈ form has quadratic invariant one and underlying bilinear signature eight; the bilinear line ⟨1⟩ has symmetric signature one and no integral quadratic refinement.
- The Arf-one quadratic plane over F₂ represents Lq₂(Z)=Z/2 through the quadratic surgery invariant; the hyperbolic Arf-zero plane represents zero. Periodicity gives `Lq_(−2)=Z/2` although `Lgs_(−2)=0`.
- The de Rham generator gives Lgs₁=Ls₁=Z/2, while Lq₁=0. The zero complex gives zero under every invariant; ranks alone do not calculate these groups.

**The integral two-inverted comparison.** Prove `integralLTheoryTwoInvertedComparison`: the canonical Lgs(Z)[1/2]→Ls(Z)[1/2] is an equivalence. In degrees i≥−2 use `integralLTheoryComparisonRanges`; in degrees i≤−3 identify `Lgs_i` with `Lq_i`. The resulting comparison is multiplication by eight in residues zero and has only two-primary kernel or cokernel in other residues. Inverting two makes each map an isomorphism, and the homotopy-group detection theorem of 6.1a gives the spectrum equivalence. This supplies the coefficient-ring calculation for the tensor-module/telescope argument of 6.10.6.
(Source: CDH III, Example 2.3.13, p.46, and Proposition 3.1.14, p.54.)
*Needs:* `integralLTheoryComparisonRanges`, `integralLTheoryCalculations` and 6.1a; no use of 6.10.6 at R=Z.
**Checks.**

- In degree zero the canonical map is the identity on signature, not multiplication by eight.
- In degree −4 the map is multiplication by eight under the quadratic and symmetric signature normalizations; eight is a unit in Z[1/2].
- `Lgs_(−6)=Z/2` maps to `Ls_(−6)=0`, and Lgs₁=Ls₁=Z/2; all these groups vanish after inverting two. The integral comparison is therefore not a spectrum equivalence.

### 6.10b Two-inverted periodicity comparisons

6.10.5. Prove that for a ring R and invertible coefficient bimodule M with involution, if the mod-2 map from connective classical symmetric GW to K homotopy fixed points is n-truncated, n≥0, then Lgs(R;M)→Ls(R;M) is (n−1)-truncated.
(Source: CDHIII2026v4, Proposition 3.1.13 and full proof, printed pp.53–54.)
*Needs:* 6.10.6.

6.10.6. Prove that for any ring R, invertible coefficient bimodule M with involution and m∈Z∪{±∞}, `L(R;Q_M^≥m)[1/2]→L(R;Q_M^s)[1/2]` is an equivalence.
(Source: CDHIII2026v4, Proposition 3.1.14 and full proof, printed p.54.)

The proof requires a spectrum-level multiplicative target `genuineLTheoryModule` in EnhancedDerivedSheaves E5:presentability.2's `spectra`: Lgs(Z) is an E∞ ring spectrum, and `L(R;Q_M^≥m)` is a coherently unital module over it, natural in R, M and m, including both endpoints. Compare any prespectrum representatives through `prespectrumToSharedSpectrum`, retaining products, units and module-action coherences in this common category. Construct `poincareTensorProduct` on perfect objects with derived tensor and coefficient tensor, including the symmetry signs and form pullbacks; the module structure must descend through the ad construction and its stabilization, not merely through π₀. The degree-four class x represented by Z[−2] with signature one acts by the comparison shift.

Prove `symmetricLTheoryShiftTelescope` for every finite m∈Z: the canonical comparison identifies `L(R;Q_M^s)` with `tel_(k≥0)(Σ^(−4k)L(R;Q_M^≥m), x)`, equivalently `L(R;Q_M^≥m) ⊗_(Lgs(Z)) Ls(Z)`, compatibly with its map from the initial stage. Repeated comparison shifts send the finite Tate-truncation bound to −∞; filtered-colimit compatibility of L then gives the identification. The independent `integralLTheoryTwoInvertedComparison` of 6.10a makes this comparison an equivalence after inverting two. At m=−∞ the Poincaré structure is already symmetric, the comparison is the identity, and x acts invertibly. The integral telescope identification has no assertion at m=+∞.

For m=+∞, the Poincaré structure is quadratic. Extend `poincareTensorProduct` to the mixed products `Lq_i(Z) ⊗ Ls_j(R;M)→Lq_(i+j)(R;M)` and `Ls_i(Z) ⊗ Lq_j(R;M)→Lq_(i+j)(R;M)`, with their symmetrization compatibilities. Write s for symmetrization and e for the E₈ generator of Lq₀(Z). Prove, for every integer i, that `t_i(b)=e·b` satisfies `s_i t_i=8 id` and `t_i s_i=8 id`: the first identity uses `s(e)=8·1` in Ls₀(Z), and the second uses the mixed-product identity `e·s(a)=s(e)·a`. Establish that identity on the tensor/norm maps, whose quadratic linear parts vanish and whose bilinear maps agree, and descend through Poincaré cobordisms and integer shifts. Thus `t_i/8` is an inverse to s_i after inverting two; homotopy-group detection gives the quadratic endpoint of 6.10.6 for arbitrary R and M. This argument retains the integral comparison map and uses no integral quadratic-to-symmetric telescope equivalence.

For 6.10.5, use the finite case m=0: the fundamental square modulo two gives the truncated `Lgs→K^tC₂` comparison; the fourfold shift acts invertibly on Tate. Passing to the telescope gives the modulo-two truncation, and the two-inverted equivalence lowers the integral truncation bound by one. *Needs:* EnhancedDerivedSheaves E5:presentability.2 / `spectra` and E5:abstract.1–E5:abstract.2 for coherent monoidal/algebra/module vocabulary; §6.1a `prespectrumToSharedSpectrum`; §6.8a; the coherent tensor/module structures, finite-m shift telescope and mixed products specified here; §6.10a `integralLTheoryCalculations` and `integralLTheoryTwoInvertedComparison`.

CDH I, §5.3 and Examples 5.4.11–5.4.13, pp.114–116, construct the tensor and module structures of Poincaré categories; §7.5, Proposition 7.5.3 and Corollaries 7.5.10 and 7.5.15, pp.172–176, supply the degree-zero GW and graded L products, including the quadratic module action and symmetrization. These graded products do not construct the coherent spectrum module or prove the finite-m telescope identification. Here `poincareTensorProduct`, `genuineLTheoryModule` and `symmetricLTheoryShiftTelescope` are targets of this roadmap, built from those tensor products; a degreewise product on homotopy groups does not substitute for the spectrum module. The endpoint argument uses these mixed graded products and the E₈ normalization of CDH III, Example 2.3.13, p.46.

**Checks.**

- Tensoring with the rank-one bilinear unit over Z retains the coefficient line and form; tensoring with the zero object gives zero. A unital action cannot take both to zero.
- Exchanging two degree-one tensor factors gives sign −1; forgetting that symmetry changes the coefficient involution. The class Z[−2] has signature one in Lgs₄(Z); its action shifts the comparison by four. A signature-eight E₈ class gives a different integral action, even though both become units after inverting two.
- Lgs₀(Z)→Ls₀(Z) is an identity on signature, whereas Lgq₀(Z)→Lgs₀(Z) multiplies signature by eight. For n=0, 6.10.5 gives a (−1)-truncated map, not an unqualified spectrum equivalence.
- For finite m, iterating the shifts exhausts the symmetric Tate coefficient; at m=−∞ the comparison is already the identity. At m=+∞ every truncation remains zero under the shifts, so this exhaustion argument does not apply.
- At R=M=Z with positive sign and m=+∞, naturality of symmetrization gives `8(xa)=8a` on the signature-divided-by-eight invariants in degrees 4k, hence x acts as the identity on Z. The degree-zero quadratic telescope is therefore Z and its canonical map to Ls₀(Z)=Z is still multiplication by eight, with cokernel Z/8. The E₈ generator retains symmetric signature eight at every stage.
- On the symmetric signature-one line, t₀ gives the quadratic E₈ generator and s₀t₀ has signature eight. On the quadratic E₈ generator, t₀s₀ is eight copies of E₈. Multiplication by eight is not surjective on Z and becomes invertible on Z[1/2]; the endpoint equivalence uses this inversion.

### 6.11 Integral degree-zero and L-theory comparisons

6.11.1. Prove that for Z, symmetric classical GW0 is Z⊕Z generated by ⟨1⟩,⟨−1⟩; symplectic GW0 is Z generated by the rank-two alternating hyperbolic form.
(Source: CDHIII2026v4, §3.2, printed pp.54–55.)
*Needs:* 6.4 `ExactGW0`.

6.11.10. Prove that the cofiber C of Lgq(Z)→Lgs(Z) has π1=Z/2, π0=Z/8, π−1=Z/2, and all other homotopy groups zero. The commutative comparison square of 6.10a makes the map an isomorphism in degrees i≤−3 and i≥2. At −2 its source is Z/2 and its target zero, giving `C_(−1)=Z/2`. In the remaining degrees its long exact sequence is
```text
0 → Lgs₁(Z) → C₁ → Lgq₀(Z) → Lgs₀(Z) → C₀ → 0.
```
The middle map is Z→⁸Z, so its kernel is zero and its cokernel Z/8; hence C₁=Lgs₁=Z/2 and C₀=Z/8.
(Source: CDHIII2026v4, Lemma 3.2.7 and full proof, printed p.58.)
*Needs:* 6.1a cofibers and their long exact sequence; 6.8a L-spectra and symmetrization; 6.10a `integralLTheoryComparisonRanges` and `integralLTheoryCalculations`.
**Checks.**

- The E₈ generator maps to eight times the bilinear line, giving C₀=Z/8; replacing this map by the identity would make C₀ zero.
- The degree −2 quadratic Arf class gives `C_(−1)=Z/2` even though `Lgs_(−2)=0`. Symmetric residue dévissage at two cannot compute this quadratic class.
- The de Rham class injects as C₁=Z/2. At degrees −2 and 2 the cofiber groups vanish by exactness and the stated comparison ranges, so none of these three surviving groups implies four-periodicity of C.

6.11.12. Prove that the cofiber D of L−gq(Z)→L−gs(Z) is equivalent to Σ²C, with the symmetrization map identified under the two double-suspension equivalences.
(Source: CDHIII2026v4, Lemma 3.2.10 and full proof, printed p.59.)
*Needs:* 6.11.10.

### 6.12 Signatures on Witt groups of S-integers

6.12.1. Let `F` be a number field with real embeddings `ρ_1, …, ρ_(r₁)`, `S` a finite set of nonzero primes of `O_F`, and `O_(F,S)` the ring of elements of `F` that are integral at every prime outside `S`. Write `W^s(O_(F,S))` for `ExactW0` (6.4.2) of the exact category of finitely generated projective `O_(F,S)`-modules with the duality `Hom(−, O_(F,S))` and sign `+1`: classes of nondegenerate symmetric bilinear spaces `(P, B)` modulo metabolic spaces. Let `sig_S : W^s(O_(F,S)) → ℤ^(r₁)` send `[P, B]` to the vector whose `i`-th entry is the signature of the real symmetric bilinear form obtained from `B` by extension of scalars to `F` and then along `ρ_i` to `ℝ`. Prove that `sig_S` is a well-defined group homomorphism, additive on orthogonal sums and zero on metabolic spaces; that it sends the line `O_(F,S)` with `B(x,y) = xy` to `(1, …, 1)`; that for `S ⊆ S′` it is the composite of extension of scalars `W^s(O_(F,S)) → W^s(O_(F,S′))` with `sig_(S′)`; that an isomorphism of number fields `τ : F → F′` carries it to the signature map of `O_(F′,τ(S))`, the real embeddings being matched by `ρ ↦ ρ ∘ τ⁻¹`; that its kernel is finite; and that its image has rank `r₁`, that is, finite index in `ℤ^(r₁)`. For `r₁ = 0` the conclusion is that `W^s(O_(F,S))` is finite.
Route: (i) Extension of scalars `W^s(O_(F,S)) → W^s(F)` is injective, by 6.12.2 for the Dedekind domain `O_(F,S)`. (ii) Finiteness of the kernel. At a nondyadic prime outside `S` the completion of `(P, B)` is unimodular, hence diagonal with unit entries (2.6.11), so its local Witt class is determined by the rank parity and the signed discriminant `(−1)^(n(n−1)/2)·det B` of `P ⊗ F`, `n` its rank. That signed discriminant has even valuation at every prime outside `S`, and such square classes form a finite group, by the finiteness of the class group and Dirichlet's unit theorem. The Witt groups of the completions at the primes of `S` and above `2` are finite (QuadraticFormInvariants Layer 6), and on the kernel all real components vanish. By the injectivity of the global-to-local Witt map (GlobalQuadraticForms §8.3) an element of the kernel is determined in `W(F)` by finitely many data with finitely many values, and by (i) also in `W^s(O_(F,S))`. (iii) The image. By the localisation sequence 6.9.3 in degree zero, with the comparison of 6.8a between classical symmetric `GW₀` of a Dedekind ring and the stable theory, the cokernel of `W^s(O_(F,S)) → W^s(F)` embeds in a direct sum of symmetric L-groups of finite residue fields, each annihilated by `4`; so the image of `sig_S` contains `4` times the image of the signature on `W^s(F)`. For each `i` weak approximation gives `a ∈ F^×` positive at `ρ_i` and negative at the other real embeddings, and `⟨1, a⟩` has signature `2` at `ρ_i` and `0` elsewhere; hence the image of `sig_S` contains `8ℤ^(r₁)`.
(Source: CDH III, Corollary 2.3.16 and proof, pp.47–48.)
*Needs:* 6.4 `ExactW0`, 6.4.2a, 6.8a `weightHeartGWComparison`, 6.9.3, 6.12.2, 2.6.11, QuadraticFormInvariants Layers 1, 3, 4 and 6, GlobalQuadraticForms §8.3; for the residue groups killed by `4`, Mathlib `CharP.sq_add_sq` at odd `q` (`−1` is a sum of two squares in `𝔽_q`, so `⟨1, 1⟩ ≅ ⟨−1, −1⟩` and `4·W(𝔽_q) = 0`) and, at even `q`, the symmetric L-groups `𝔽₂` and `0` of the route of `finiteEvenFieldHomotopyLimit` (6.10); Mathlib finiteness of the class group, Dirichlet's unit theorem and weak approximation at the real places (`NumberField.InfinitePlace.denseRange_algebraMap_pi`); for the first Check, 6.11.1 and 6.4.5.
**Checks.**

- `F = ℚ`, `S = ∅`: by 6.11.1 and 6.4.5, `W^s(ℤ)` is `ℤ ⊕ ℤ` on `⟨1⟩` and `⟨−1⟩` modulo the hyperbolic class, which is `⟨1⟩ + ⟨−1⟩` because `⟨1, −1⟩` is metabolic with Lagrangian spanned by `(1, 1)`; so `sig_∅` is an isomorphism onto `ℤ`: trivial kernel, full image.
- `F = ℚ`, `S = {(2)}`: the class of the line `ℤ[1/2]` with `B(x,y) = 2xy` minus the class of the unit line has signature `0` and maps to `⟨1⟩ − ⟨2⟩ = ⟨1, −2⟩` in `W(ℚ)` under `B ↦ B/2`, which is anisotropic since `2` is not a rational square; twice it is zero because `⟨2, 2⟩ ≅ ⟨1, 1⟩`. So the kernel is finite but need not vanish once `S` is nonempty.
- The finiteness of `S` is essential: on `W(ℚ)` itself the classes `⟨p⟩ − ⟨1⟩`, `p` prime, have signature `0` and the pairwise different signed discriminants `p`, so the signature has infinite kernel there.
- `F = ℚ(i)` has `r₁ = 0`, and the theorem says that `W^s(O_(F,S))` is finite for every finite `S`, the ring `ℤ[i]` (`S = ∅`) included.

6.12.2. Let `R` be a Dedekind domain whose fraction field `K` has characteristic different from 2, and write `W^s(R)` and `W^s(K)` for `ExactW0` (6.4.2) of the finitely generated projective modules over `R`, respectively `K`, with the duality `Hom(−, R)`, respectively `Hom(−, K)`, and sign `+1`. Prove that extension of scalars `W^s(R) → W^s(K)` is injective.
Route: every class of `W^s(R)` is that of a single space `(P, B)`, since `−[Q, C] = [Q, −C]` (6.4.2). If the image of `[P, B]` vanishes, `P ⊗ K` is hyperbolic (6.4.2a and Witt cancellation over `K`) and so has a Lagrangian `Λ`. Then `Λ ∩ P` is a direct summand of `P`, since `P/(Λ ∩ P)` embeds in `(P ⊗ K)/Λ` and is therefore torsion-free, hence projective over `R`; it lies in its own orthogonal in `P`, which is saturated of the same rank, so the two agree; and restriction `P → Hom(Λ ∩ P, R)` is onto because `B` is perfect and `Λ ∩ P` is a summand. So `(P, B)` is metabolic with Lagrangian `Λ ∩ P`.
(Source: CDH III, proof of Corollary 2.3.16, p. 48.)
*Needs:* 6.4 `ExactW0`, 6.4.2a, QuadraticFormInvariants Layer 1 (Witt cancellation); Mathlib `Module.free_of_finite_type_torsion_free'` and `Module.projective_of_localization_maximal` (a finitely generated torsion-free module over a Dedekind domain is locally free, hence projective).

### Examples

Over a field with `2` invertible, the symmetric `W₀` of finite-dimensional vector spaces is additively isomorphic to the underlying Witt group of QuadraticFormInvariants Layer 4 under `B ↦ B(x,x)/2`. This convention is not a unital tensor-ring comparison: the bilinear unit `⟨1⟩` maps to `⟨1/2⟩`. The hyperbolic plane has Witt class `0` and nonzero class in `GW₀`. For the hyperbolic category `HE` the Grothendieck–Witt space is `K(E)`. The zero exact category has all hermitian groups zero. Over `ℤ`, `GW₀^s(ℤ) = ℤ ⊕ ℤ` is generated by `⟨1⟩` and `⟨−1⟩`; the higher integer groups are outside this roadmap.

### Dependencies

GrothendieckEulerForms Layer 0 (intrinsic exact structures, conflation-exact functors) and Layer 2 (exact Grothendieck groups), Tau Ceti `ExactStructure` and `ExactK0`; Layer 2 (the field and signed hermitian comparisons); the 6.1 targets; StableHomotopyKTheory §§3.15, 3.25, 3.28 and 4.14 (plus factorization, H-space recognition, the H-space structure on `BGL(R)⁺`); ArithmeticGaloisDuality R02.3.1 and R02.4.1–R02.4.4 (the high-degree restriction and cohomological dimension at all places, used by 6.10); Tau Ceti `TauCeti.IntegralLattice.eight_dvd_sigPos_sub_sigNeg_of_isUnimodular` and `TauCeti.IntegralLattice.typeE₈RootLattice` with IntegralLattices milestone 6A (the signature of an even unimodular lattice modulo eight, the `E₈` lattice and the classification of indefinite unimodular lattices, used by the integral Wall-form calculation of 6.8); QuadraticFormInvariants Layers 1, 3, 4 and 6 and GlobalQuadraticForms §8.3, used by 6.12; Mathlib `CategoryTheory.nerve`, `SSet.toTop`, `HomotopyGroup`, `CategoryTheory.MorphismProperty.Localization`, biproducts and `IsPullback`, and for 6.12 the finiteness of the class group, Dirichlet's unit theorem, `NumberField.InfinitePlace.denseRange_algebraMap_pi`, `CharP.sq_add_sq`, `Module.free_of_finite_type_torsion_free'` and `Module.projective_of_localization_maximal`.

## Downstream consumers

Arithmetic statistics (families of forms and number fields with their heights and measures) and Diophantine approximation (heights and approximation constants) consume SuccessiveMinima together with Layers 0 and 1; integer-relation and lattice-reduction methods in Diophantine approximation and in effective Diophantine methods consume the LLL-reduced bases of Layer 5 through the reducedness predicate and approximation factor; metric number theory consumes Layer 4. The Grothendieck–Witt groups of Layer 6 are the degree-zero and higher hermitian invariants against which a stable Poincaré-category treatment of hermitian K-theory is compared. LevelOneAutomorphicFormsForClassicalGroups consumes the integral spinor norms of 2.10, ComplexMultiplicationAndExplicitReciprocityPartII the short independent vectors of 2.11, and ArithmeticKTheory the signature map of 6.12.

## Provenance

This section is secondary; it maps targets to an existing formalisation outside Tau Ceti and prescribes nothing. [LeanPool/lean-pool](https://github.com/LeanPool/lean-pool/tree/f8b9b721d616a2cc0b22fc226e4a9e3dd6cea2d0), read at commit `f8b9b721`, is an Apache-2.0 collection of Lean formalisation projects maintained outside Mathlib. It is not a dependency: it is built against an earlier Lean toolchain and Mathlib release, so a statement read there is compared with the target here before it is used, and a proof adapted from it keeps the Apache-2.0 attribution. Two of its folders bear on this roadmap.

- **Sums of three squares, 4.3.** [`LeanPool/SumsThreeSquares/`](https://github.com/LeanPool/lean-pool/tree/f8b9b721d616a2cc0b22fc226e4a9e3dd6cea2d0/LeanPool/SumsThreeSquares) (three files) proves that a square-free `n ≡ 3 (mod 8)` is a sum of three squares (`LeanPool.SumsThreeSquares.blueprint_case_mod8_eq3`) by the geometry-of-numbers argument of Ankeny and Davenport: Dirichlet's theorem on primes in progressions supplies an auxiliary prime, and Minkowski's convex-body theorem, applied to an ellipsoid, the required lattice point. Here that fact is the positivity of the `n ≡ 3 (mod 8)` branch `r₃(n) = 48h(d)/w(d)` of `gauss_three_square_class_number`, reached instead through `three_square_hurwitz` and the conductor relation. The counts `gauss_signed_three_square_count`, `three_square_hurwitz` and `primitive_three_square_moebius`, the other branches of `gauss_three_square_class_number`, `siegelQuadraticLowerBound` and Duke's theorem have no counterpart there. Its `MinkowskiConvex.lean` proves, for `ℤⁿ` in `ℝⁿ`, the Minkowski theorem used here from Mathlib.
- **Hasse–Minkowski over `ℚ`, supplier material only.** [`LeanPool/HasseMinkowski/`](https://github.com/LeanPool/lean-pool/tree/f8b9b721d616a2cc0b22fc226e4a9e3dd6cea2d0/LeanPool/HasseMinkowski) (23 files, namespace `HasseMinkowski`) defines the Hilbert symbol of a field with values in `{0, ±1}`, computes it over `ℝ` and every `ℚ_p`, proves Hilbert reciprocity over `ℚ` and the existence of a rational number with prescribed local symbols, defines the invariant `∏_{i<j}(a_i,a_j)` of a diagonal form, and proves `HasseMinkowski.hasseMinkowski` (a form over `ℚ` is isotropic exactly when it is isotropic over `ℝ` and every `ℚ_p`) and Meyer's theorem `HasseMinkowski.meyer`. The parts this roadmap uses are `K = ℚ` cases of material it consumes rather than owns: the isotropy theorem of GlobalQuadraticForms Layer 5 behind 2.1.6, and the local Hilbert symbol and Hasse invariant of QuadraticFormInvariants Layer 6 behind 3.3.7, whose `c` has the same `i<j` convention. Hilbert reciprocity over a number field is already Tau Ceti's `TauCeti.hilbertSymbol_productFormula`. The folder has no local classification (2.1.5), no isometry form of the local–global principle (2.1.7), no number field other than `ℚ` and no integral lattices.

Outside 4.3, no section owned here has a counterpart in either folder.

## Scope and ownership

This roadmap owns: the covolume calculus of discrete full lattices in real inner-product spaces beyond what Mathlib, Tau Ceti and SuccessiveMinima state (projections, primitive intersections), using Tau Ceti's reciprocal inner-dual covolume `ZLattice.covolume_dual`; the elementary ordered-product and ball-volume bounds, and the comparison of the real successive minima with Tau Ceti's squared-norm successive minima `TauCeti.IntegralLattice.successiveMinimum`; integral quadratic lattices over a Dedekind domain with localisation, descent, genus and proper spinor genus over a number field; the special genera and Kneser's neighbours of hermitian lattices over a number field; Landherr's theorem for hermitian forms over a quadratic extension of number fields, with the existence of hermitian spaces with prescribed local invariants and the product formula, coherent and incoherent collections, embeddings, representations and isotropy, and nondegenerate subspaces up to the unitary group (Layer 2a); invariant factors over a discrete valuation ring and Voight's atomic normal forms; integral hermitian lattices over a quadratic extension, with the dual, scale, norm and volume of a hermitian lattice and, over a local field of characteristic zero, its Jordan splittings and the unimodular and norm-maximal lattices; the gluing of lattices over a Dedekind domain from local data and the index of two lattices over a discrete valuation ring; quaternionic hermitian lattices over a quaternion order; Witt's theorems, the determinant class and Jacobson's theorem for hermitian spaces over a field with involution, the classification of hermitian spaces with their Witt index over a nonarchimedean local field of characteristic zero, and signed hermitian forms over a local field of odd residue characteristic; hermitian representation counts, local densities (with the local densities of hermitian lattices at every place of a nonarchimedean local field of characteristic zero and their values by the Jordan type), Siegel polynomials and the Cho–Yamauchi formula; finite stabilizers and class sets over number rings, the mass of a genus, the adelic mass identity and the mass formula for maximal lattices; the orthogonal-sum and rescaling identities for the theta series of a positive definite lattice on Tau Ceti's integral-lattice carrier, whose theta series is Tau Ceti's series of the real model; Dani–Margulis, Ratner's three theorems, Margulis's theorem on quadratic values and Duke's theorem with their analytic inputs; the finite Poisson samples used by the pointwise ergodic theorem, with their point measures, counts, restrictions to disjoint windows and expected sums; packing and covering radii, Gaussian lattice sums as values of Tau Ceti's coset theta series `ZLattice.thetaCoset`, and the Gaussian transference estimates; star bodies, critical determinants and critical lattices; Siegel's mean value theorem; LLL-reduced bases; and the hermitian K-theory of exact categories from dualities to the nonconnective spectrum, including the adapters from GeneralAlgebraicKTheory’s ordinary K-theory and from hermitian K-theory to GeneralizedCohomology's Γ-space group completion and prime completion, BordismFormalGroups F6.5's generic stable foundations and finite-group norm/Tate construction, EnhancedDerivedSheaves' stable calculus and spectral comparisons, and TopologicalKTheory's complex classifier/Bott package; and Wall's nonsingular quadratic forms and formations, the Arf invariant over finite fields of characteristic two beyond `𝔽₂` (the `𝔽₂` algebra is GeometricTopology's, below), and the resulting simply connected quadratic L-groups of `ℤ`.

GeneralAlgebraicKTheory owns the ordinary Q/S constructions, categorical homotopy tools, nonconnective K-theory, common ring models, plus/Q and Bass/Schlichting comparisons, generic finite-filtration dévissage and ordinary finite-field calculation. The ordinary names in §§6.1.1–6.1.5, 6.1.7, 6.1b and 6.10 are consumer aliases for those interfaces. This roadmap supplies their right-projective, common-spectrum and hermitian adapters, including duality and coefficient comparisons; §6.10 consumes StableHomotopyKTheory's arbitrary-target plus factorization and H-space recognition. AlgebraicKTheory A0–A2, A5's matrix/Steinberg constructions and A6 supply the low-degree matrix and patching interfaces. The native finite-projective category and GrothendieckEulerForms' split/exact K₀ retain their owners. Section 6.1.7 compares the supplied ordinary models and low-degree maps with these right-projective conventions. Ordinary constructions precede their hermitian applications.

The successive-minima calculus and Minkowski's theorems are consumed from SuccessiveMinima. It supplies the Gram–Hadamard bounds (its 0.1), the integral basis with the flags of a prescribed real basis of lattice vectors (0.2.1), the foundational `MeasureTheory.successiveMin` with its identification with Tau Ceti's body minima `ZLattice.successiveMin` and their threshold calculus, attainment, monotonicity in the body and the lattice, scaling, transport and integral minimum flag (Layer 1), the lower half of Minkowski's second theorem with its box and cross-polytope sharpness (2.1), and Minkowski's linear forms theorem (2.2). The positivity and index monotonicity of the body minima and the upper half of Minkowski's second theorem are pinned Tau Ceti theorems, used without restatement (see the list below). Layers 1 and 4 state their minima targets against these; the comparison with Tau Ceti's squared-norm successive minima `TauCeti.IntegralLattice.successiveMinimum`, which SuccessiveMinima leaves to this roadmap, is 1.2.14.

Other roadmaps cite ids of two earlier numberings of this roadmap; each now lives where the arrow says. In the numbering with §0.1 for Gram–Hadamard bounds and §§1.2–1.5 for the successive minima and Minkowski's theorems:

- §0.1 `hermitian_gram_hadamard` → SuccessiveMinima 0.1.2.
- §1.2 `successiveMin`, `successiveMin_isLeast` and `exists_successiveMin_witnesses` → Tau Ceti `ZLattice.successiveMin` and `ZLattice.successiveMin_isLeast` (`TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean`), and SuccessiveMinima 1.5. §1.2 here is the squared-norm minima.
- §1.3 `minkowski_second_lower` (Minkowski's lower inequality and its sharpness) → SuccessiveMinima 2.1.4–2.1.6.
- §1.4 `minkowski_linear_forms` → SuccessiveMinima 2.2.2.
- §1.5 `minkowski_second_upper` (Minkowski's upper inequality) → Tau Ceti `ZLattice.prod_successiveMin_mul_measure_le_two_pow_mul_covolume` and its real form `ZLattice.prod_successiveMin_mul_measureReal_le_two_pow_mul_covolume` (`TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean`).

In the numbering with §1.3 for positivity, index monotonicity and Minkowski's upper inequality:

- §1.3.1 `successiveMin_pos`, §1.3.2 `monotone_successiveMin` and §1.3.3 `prod_successiveMin_mul_measureReal_le_two_pow_mul_covolume` → Tau Ceti `ZLattice.successiveMin_pos`, `ZLattice.monotone_successiveMin` (`TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean`) and `ZLattice.prod_successiveMin_mul_measureReal_le_two_pow_mul_covolume` (`TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean`).

The ownership boundary with `OrthogonalTamagawaAndLatticeMass` assigns the shared orthogonal mass inputs to this roadmap: §3.3 is the single owner of `orthogonalTamagawa_two` over number fields, the orthogonal gauges and their comparisons, and `smoothMaximalOrthogonalModel` with its reductive quotient, dyadic maximal-lattice congruence theory and canonical local volume. OrthogonalSpinGroups names `OrthogonalTamagawaAndLatticeMass` as the home of the orthogonal Tamagawa number and the mass formula and plans neither; `OrthogonalTamagawaAndLatticeMass` consumes them from §3.3 with their rank and maximality hypotheses, so the `ℚ` and `ℚ_p` specializations named in OrthogonalSpinGroups' consumer contract and in IntegralLattices' moved-out owner table are these same results. `OrthogonalTamagawaAndLatticeMass` owns the remaining orthogonal specialization: strong approximation for Spin, Eichler's theorem, the full Smith–Minkowski–Siegel formula for arbitrary genera and general dyadic lattice formulas beyond the maximal case. The adelic mass identity and maximal-lattice mass formula of §3.3 are owned here; extending their local factors to arbitrary lattices belongs to that successor. The spinor norm itself, with its local and real images, its odd-prime integral stabilizer image and its finite adelic form over `ℚ`, is consumed from Tau Ceti, where OrthogonalSpinGroups Layers 1–3 built it; this roadmap cites no section of that roadmap.

It leaves to other roadmaps, and cites: the successive-minima calculus, Gram–Hadamard bounds, the lower half of Minkowski's second theorem and the linear forms theorem (SuccessiveMinima Layers 0–2); the field theory of quadratic forms (QuadraticFormInvariants Layers 0–6 and 9: square classes and diagonal forms, hyperbolic planes and Witt cancellation, quaternion algebras, discriminants, the Witt ring, the Brauer-valued invariants, classification over a local field, the Scharlau transfer); finite local reciprocity, which gives the norm index two of a quadratic extension of local fields (ClassFieldTheory Layer 6); the quadratic Hasse norm adapter and the Tau Ceti inputs of GlobalQuadraticForms 4.1, item 3, and isotropy and isometry over number fields (GlobalQuadraticForms Layers 4, 5 and 6); integral lattices over `ℤ` and `ℤ_p` with their duals, discriminant groups, overlattices, Jordan splittings, genera over `ℤ`, Minkowski reduction and class-number finiteness over `ℤ`, the local automorphism density over `ℤ_p`, the masses over `ℤ` and the classification of indefinite unimodular lattices (Completed IntegralLattices Layers 1, 2 and 4; IntegralLattices milestones 2A–2G, 3A–3F, 4A–4C, 6A, 7A, 7C and 7E); the Pin and Spin groups and the double cover (RepresentationTheory/SpinRepresentations Layer 2); matrix Lie groups and the closed-subgroup theorem (RepresentationTheory/LieGroups Layer 2); Henk's lattice-point bounds by successive minima and Davenport's lattice-point estimate (SieveMethodsAndPrimePatterns §0.11a); the finite quadratic Arf algebra over `𝔽₂`: the Arf invariant of a nonsingular quadratic form on a finite-dimensional `𝔽₂`-space with its basis independence, isometry invariance and additivity on orthogonal sums, the decomposition into hyperbolic and anisotropic planes, the classification by dimension and Arf invariant, the zero counts and the Lagrangian criterion (GeometricTopology Layer 4.3.1, consumed under the supplier gap gap:finite-quadratic-arf; §6.8 extends it to every finite field of characteristic two); the Howe–Moore theorem and Moore ergodicity (ProbabilisticAndMetricNumberTheory §4.9a), Mahler's compactness criterion for `SL_n(ℝ)/SL_n(ℤ)` (§4.9b) and finite-label entropy (§5.1a); finite adelic points, quotient and Tamagawa measures, reduction theory and the finite volume of arithmetic quotients, and strong approximation (AdelicAlgebraicGroups AA.1, AA.2, AA.3 and AA.4.2); the unitary and special unitary groups of a hermitian space (ReductiveGroups 9D.1); exact structures and conflation-exact functors (GrothendieckEulerForms Layer 0, Tau Ceti `ExactStructure`) and exact Grothendieck groups (GrothendieckEulerForms Layer 2, Tau Ceti `ExactK0`); the proper classes of primitive positive definite binary quadratic forms, their correspondence with ideal classes of imaginary quadratic orders and the unit groups of those orders (IntegralLattices Layer B, milestones B2, B4 and B5); Construction A (Completed AlgebraicCodingTheory Layer 6); Poisson summation on a full lattice with the Gaussian Fourier transform, the real model of a positive definite `TauCeti.IntegralLattice`, and the theta and coset theta series of a lattice with their convergence, holomorphy, expansions, orthogonal sums and rescaling (ThetaSeries Layers 1, 2C, 2D, 2G and 3); the Dedekind Gamma product and completion multiplier, the continued and completed Dedekind zeta functions with their functional equation, and the continued finite-order Hecke L-functions (LFunctions Layers 0, 3 and 5); the factorization `ζ_E = ζ_K · L(s, η_{E/K})` of the Dedekind zeta function of a quadratic extension through its quadratic Hecke character (AnalyticNumberTheoryPartI §2.7); the adelic Schwartz–Bruhat space of a vector space over a number field, the characters of `A_K/K` with their self-dual measures, the Fourier transform for a nondegenerate pairing and Poisson summation (AnalyticNumberTheoryPartII §§5.3g–5.3h); the arithmetic duality of number fields, through the high-degree restriction isomorphism and the cohomological dimension of `G_{K,S}` at all places (ArithmeticGaloisDuality R02.3.1 and R02.4.1–R02.4.4); and the factorization of maps through a plus construction, the H-space recognition theorem and the H-space structure on `BGL(R)⁺` (StableHomotopyKTheory §§3.15, 3.25, 3.28 and 4.14). General theta modularity, strong approximation for spin groups, the Smith–Minkowski–Siegel formula for arbitrary genera, Poisson random measures whose intensity has infinite total mass, with their laws, Campbell measures of general random measures, and the stable stems of spheres are not part of this roadmap: the pointwise ergodic theorem of 4.2 samples only finite Poisson configurations on windows of finite measure, and no target of Layer 6 uses the stable stems. The harmonic ternary theta specialization and the numerical orthogonal Tamagawa input needed above are constructed here.

Outside this roadmap, for a Part II built on Layer 6: the 2-adic comparison `GW → K^{hC₂}` for rings of S-integers of number fields (Berrick–Karoubi–Schlichting–Østvær, Theorem 2.2) with its motivic and étale foundations, and the higher symmetric and symplectic Grothendieck–Witt groups of ℤ (Calmès–Dotto–Harpaz–Hebestreit–Land–Moi–Nardin–Nikolaus–Steimle III, Theorems 3.2.2, 3.2.9 and 3.2.13). Finite generation of `K_n(O_{K,S})` for finite S and the integral K-groups of number rings are arithmetic K-theory and are not owned here either. Layer 6 ends with the delooping, derived localization, finite-field and integral L-theory statements that such a Part II consumes.

Already in Mathlib or Tau Ceti, used without restatement: Blichfeldt's theorem (`MeasureTheory.exists_pair_mem_lattice_not_disjoint_vadd`), Minkowski's first theorem in its strict and compact forms (`exists_ne_zero_mem_lattice_of_measure_mul_two_pow_lt_measure`, `…_le_measure`), the covolume of an ideal lattice under the mixed embedding (`NumberField.mixedEmbedding.covolume_idealLattice`, `covolume_integerLattice`), the bounded ideal-class representatives (`NumberField.exists_ideal_in_class_of_norm_le`) and the unit rank (`NumberField.Units.finrank_modTorsion`); the successive minima of a discrete full lattice with respect to a convex body, with their attainment, positivity and index monotonicity (`ZLattice.successiveMin`, `ZLattice.successiveMin_isLeast`, `ZLattice.successiveMin_pos`, `ZLattice.monotone_successiveMin`, Tau Ceti, `TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean`), and the upper half of Minkowski's second theorem on them (`ZLattice.prod_successiveMin_mul_measure_le_two_pow_mul_covolume`, `ZLattice.prod_successiveMin_mul_measureReal_le_two_pow_mul_covolume`, Tau Ceti, `TauCeti/NumberTheory/GeometryOfNumbers/MinkowskiSecond.lean`); the squared covolume as a Gram determinant (`ZLattice.covolume_sq_eq_det_gram`, Tau Ceti) and the Gram determinant of the image of an orthonormal basis as a squared normal determinant (`LinearMap.normDet_sq_eq_det_gram`, Mathlib, of which the family form `det Gram(v) = ‖det_b v‖²` is the case `U = EuclideanSpace 𝕜 (Fin n)`); the dual lattice (`LinearMap.BilinForm.dualSubmodule`), for the inner product Tau Ceti's `ZLattice.dual` with its discreteness and fullness instances and the reciprocal covolume `ZLattice.covolume_dual` (`TauCeti/Algebra/Module/ZLattice/Dual.lean`, `Covolume.lean`); the real model of a positive definite integral lattice (`TauCeti.IntegralLattice.realModel`, `TauCeti/Algebra/Module/ZLattice/RealModel.lean`) and its natural-valued squared-norm successive minima with their threshold form, monotonicity, first minimum, simultaneous attainment and positivity (`TauCeti.IntegralLattice.successiveMinimum`, `TauCeti/LinearAlgebra/IntegralLattice/PosDef/SuccessiveMinima.lean`); Poisson summation over a full lattice with its summability and the Schwartz Gaussian (`SchwartzMap.tsum_eq_tsum_dual_fourier`, `SchwartzMap.tsum_eq_tsum_dual_fourier_of_even`, `ZLattice.summable_poisson_left`, `ZLattice.summable_poisson_right`, `SchwartzMap.gaussian`, `TauCeti.fourier_cexp_pi_mul_I_mul_norm_sq_mul`); the theta and coset theta series of a lattice with summability, holomorphy, rescaling and `q`-expansions, and the coefficients of the theta series of a real model (`ZLattice.thetaSeries`, `ZLattice.thetaCoset`, `TauCeti.IntegralLattice.qExpansion_two_thetaSeries_realModel_coeff` and the other declarations listed under *From Tau Ceti*, `TauCeti/NumberTheory/ModularForms/ThetaSeries/`); the spinor norm `θ(τ_{v₁}⋯τ_{v_r}) = [Q v₁ ⋯ Q v_r]` on `O(Q)` and `SO(Q)` with the Spin image identified with its kernel (Tau Ceti `CliffordAlgebra.orthogonalSpinorNorm`, `CliffordAlgebra.spinorNorm`, `CliffordAlgebra.range_spinToSpecialOrthogonal_eq_ker_spinorNorm`), its images over a nonarchimedean local field with `2 ≠ 0` and over `ℝ` by dimension and signature (`CliffordAlgebra.index_range_spinorNorm_of_finrank_eq_two_of_anisotropic`, `CliffordAlgebra.spinorNorm_surjective_iff_not_anisotropic_of_finrank_eq_two`, `TauCeti.QuadraticMap.spinorNorm_surjective_of_three_le_finrank`, `CliffordAlgebra.spinorNorm_eq_one_of_posDef`, `CliffordAlgebra.spinorNorm_eq_one_of_negDef`, `CliffordAlgebra.spinorNorm_surjective_of_indefinite`), its image, the unit square classes, on the proper integral isometries of an orthogonal unit-norm basis of rank at least two over `ℤ_p` for odd `p` (`TauCeti.QuadraticMap.map_spinorNorm_comap_integralOrthogonalSubgroup_eq_unitSquareClasses`) and its finite adelic form over `ℚ` (`TauCeti.QuadraticMap.OrthogonalCompactOpens.adelicSpinorNorm`); the finiteness of isometries into a positive definite `ℤ`-lattice (`IntegralLattice.IsPosDef.finite_isometry`) and representation numbers (`IntegralLattice.representationNumber`); the Witt and Witt–Grothendieck rings of a field (`WittRing`, `WittGrothendieckRing`); involutive dualities on a category (`Functor.IsInvolutiveDual`, `Functor.dualityEquivalence`); lattice-point counts with an error term for Lipschitz boundaries (`TauCeti.NumberTheory.GeometryOfNumbers.LatticePointCount`), which Layer 4 does not reprove; exact categories with their conflations, exact functors and `K₀` (the `TauCeti.CategoryTheory.Exact.*` modules and `TauCeti.ExactK0`); binary quadratic forms with their `SL(2, ℤ)` action, reduced forms and the Hurwitz class number (`TauCeti.BinaryQuadraticForm`, `TauCeti.BinaryQuadraticForm.posDef`, `TauCeti.reducedForms`, `TauCeti.hurwitzClassNumber`); orthogonal sums, rescaling and evenness of integral lattices (`TauCeti.IntegralLattice.orthogonalSum`, `TauCeti.IntegralLattice.scale`, `TauCeti.IntegralLattice.IsEven`); and the divisibility by eight of the signature of an even unimodular lattice (`TauCeti.IntegralLattice.eight_dvd_sigPos_sub_sigNeg_of_isUnimodular`) and the `E₈` root lattice (`TauCeti.IntegralLattice.typeE₈RootLattice`). Where a target here is a variant of one of these, its entry says in one clause how it differs.

## Exact supplier contracts

### From Mathlib

`ZLattice.covolume`, `ZLattice.covolume_eq_det_mul_measureReal`, `ZLattice.covolume_div_covolume_eq_relIndex'`, `ZLattice.comap`, `Module.Basis.ofZLatticeBasis`, `Matrix.gram` with `Matrix.gram_eq_conjTranspose_mul`, `InnerProductSpace.gramSchmidt`, `Submodule.exists_smith_normal_form_of_le`, `LinearMap.BilinForm.dualSubmodule`, `LinearMap.BilinForm.dualBasis` and `LinearMap.BilinForm.dualSubmodule_span_of_basis`, `ConvexBody`, `gauge` and the gauge lemmas named in Layer 4, `MeasureTheory.exists_pair_mem_lattice_not_disjoint_vadd` and the two Minkowski theorems, `Submodule.IsFullLattice`, `QuadraticMap`, `QuadraticForm`, `LinearMap.IsSymm`, `Quaternion` and `QuaternionAlgebra`, `Subgroup.index` and `Subgroup.relIndex`, `ZMod`, `Nat.card`, `Polynomial` with `Polynomial.derivative`, `Metric.infEDist`, `CategoryTheory.nerve`, `SSet.toTop`, `HomotopyGroup`, `CategoryTheory.MorphismProperty.Localization`, `CategoryTheory.IsPullback`, biproducts, `FreeAbelianGroup`, `QuadraticMap.polar`, `QuadraticMap.polarBilin`, `LinearMap.Nondegenerate`, `QuadraticMap.Equivalent`, `CharP` and `Algebra.trace` for the Wall forms and the Arf invariant of §6.8; `Module.length`, `Algebra.trace` and `Algebra.norm` for the index of 2.5.7 and the hermitian lattices and spaces of 2.7 and 2.9; `NumberField.InfinitePlace.denseRange_algebraMap_pi`, `CharP.sq_add_sq`, `Module.free_of_finite_type_torsion_free'` and `Module.projective_of_localization_maximal` for 6.12. The analytic and dynamical layers use `ContRepresentation`, `MeasureTheory.Lp.compMeasurePreservingₗᵢ`, `ErgodicSMul`, `ProbabilityTheory.Kernel`, `ProbabilityTheory.condDistrib`, `ProbabilityTheory.poissonMeasure`, `ProbabilityTheory.iIndepFun`, `MeasureTheory.Measure.pi`, `Besicovitch.multiplicity`, `MvPolynomial.pderiv`, `Complex.Gammaℝ`, `Complex.Gammaℂ` and `jacobiSym`. Layer 2a uses `Algebra.IsQuadraticExtension`, `Algebra.TensorProduct` (the algebras `E ⊗[K] K_v`), `Matrix.IsHermitian` and `Matrix.PosDef` (Gram matrices, and signatures at a real place). Each is used with its actual hypotheses; in particular `QuadraticMap.associated`, `QuadraticForm.discr` and `QuadraticForm.baseChange` are used only where `2` is invertible.

### From Tau Ceti

`ZLattice.covolume_sq_eq_det_gram`; the inner dual `ZLattice.dual` (`TauCeti/Algebra/Module/ZLattice/Dual.lean`, with its `DiscreteTopology` and `IsZLattice` instances) and `ZLattice.covolume_dual`, `covol(L^∨) = covol(L)⁻¹` for a discrete full lattice in a finite-dimensional real inner-product space (`TauCeti/Algebra/Module/ZLattice/Covolume.lean`), used by 0.3.2, 0.3.3 and 4.4.3; the successive minima `ZLattice.successiveMin` with `ZLattice.successiveMin_isLeast`, `ZLattice.successiveMin_pos`, `ZLattice.monotone_successiveMin` and the threshold form `ZLattice.successiveMin_le_iff_finrank` (`TauCeti/Algebra/Module/ZLattice/SuccessiveMinima.lean`), used by 1.2.14, 4.4.13 and 4.4.14; the real model `TauCeti.IntegralLattice.realModel` of a positive definite `TauCeti.IntegralLattice`, with `TauCeti.IntegralLattice.norm_sq_realModelMap` (`‖1 ⊗ x‖² = B(x,x)`), `TauCeti.IntegralLattice.RealModelSpace.finrank_eq` (the real model space has the rank of the lattice), `TauCeti.IntegralLattice.realModelCarrierEquiv` and its `DiscreteTopology` and `IsZLattice` instances (`TauCeti/Algebra/Module/ZLattice/RealModel.lean`), used by 1.2.14 and 3.4.1; the natural-valued squared-norm successive minima `TauCeti.IntegralLattice.successiveMinimum` with `TauCeti.IntegralLattice.successiveMinimum_le_iff`, `TauCeti.IntegralLattice.monotone_successiveMinimum`, `TauCeti.IntegralLattice.IsPosSemidef.successiveMinimum_zero`, `TauCeti.IntegralLattice.IsPosSemidef.exists_linearIndependent_integralNorm_eq_successiveMinimum` and `TauCeti.IntegralLattice.IsPosDef.successiveMinimum_pos` (`TauCeti/LinearAlgebra/IntegralLattice/PosDef/SuccessiveMinima.lean`), used by 1.2.13a and 1.2.14; the theta series `ZLattice.thetaSeries` and coset theta series `ZLattice.thetaCoset` with `ZLattice.summable_thetaSeries`, `ZLattice.mdifferentiable_thetaSeries`, `ZLattice.thetaCoset_eq_of_sub_mem` (`ThetaSeries/Basic.lean`), `ZLattice.thetaSeries_smul` (`ThetaSeries/Functoriality.lean`), `ZLattice.IsEven.hasSum_thetaSeries_qParam` and `ZLattice.IsIntegral.hasSum_thetaSeries_qParam_two` (`ThetaSeries/QExpansion.lean`), and `TauCeti.IntegralLattice.qExpansion_two_thetaSeries_realModel_coeff` and `TauCeti.IntegralLattice.IsEven.qExpansion_thetaSeries_realModel_coeff` (`ThetaSeries/RealModel.lean`), all under `TauCeti/NumberTheory/ModularForms/`, used by 3.4.1 and 4.4.4; Poisson summation over a full lattice `SchwartzMap.tsum_eq_tsum_dual_fourier` and its even form `SchwartzMap.tsum_eq_tsum_dual_fourier_of_even` (`TauCeti/Analysis/Fourier/Poisson/Lattice.lean`), `ZLattice.summable_poisson_left` and `ZLattice.summable_poisson_right` (`TauCeti/Analysis/Distribution/SchwartzSpace/ZLattice.lean`), the Schwartz Gaussian `SchwartzMap.gaussian` (`TauCeti/Analysis/Distribution/SchwartzSpace/Gaussian.lean`) and `TauCeti.fourier_cexp_pi_mul_I_mul_norm_sq_mul` (`TauCeti/Analysis/SpecialFunctions/Gaussian/FourierTransform.lean`), used by 4.4.5 and 4.4.6; `TauCeti.IntegralLattice`, `TauCeti.IntegralLattice.dualCarrier`, `TauCeti.IntegralLattice.IsPosDef.finite_isometry`, `TauCeti.IntegralLattice.representationNumber` (the number of lattice vectors with `B(x,x) = n`), `TauCeti.IntegralLattice.minimum`, `TauCeti.IntegralLattice.orthogonalSum`, `TauCeti.IntegralLattice.scale` and `TauCeti.IntegralLattice.IsEven`, on which 3.4 reads the theta series; `CliffordAlgebra.orthogonalSpinorNorm` and `CliffordAlgebra.spinorNorm` with `CliffordAlgebra.range_spinToSpecialOrthogonal_eq_ker_spinorNorm` (`TauCeti/LinearAlgebra/CliffordAlgebra/Spin/SpinorNorm/Basic.lean`), the local images `CliffordAlgebra.index_range_spinorNorm_of_finrank_eq_two_of_anisotropic`, `CliffordAlgebra.spinorNorm_surjective_iff_not_anisotropic_of_finrank_eq_two` and `TauCeti.QuadraticMap.spinorNorm_surjective_of_three_le_finrank` (`TauCeti/NumberTheory/LocalField/QuadraticForm/SpinorNorm/`), the real images `CliffordAlgebra.spinorNorm_eq_one_of_posDef`, `CliffordAlgebra.spinorNorm_eq_one_of_negDef` and `CliffordAlgebra.spinorNorm_surjective_of_indefinite` (`TauCeti/LinearAlgebra/CliffordAlgebra/Spin/Real/SpinorNorm.lean`), the odd-prime integral stabilizer image `TauCeti.QuadraticMap.map_spinorNorm_comap_integralOrthogonalSubgroup_eq_unitSquareClasses` (`TauCeti/NumberTheory/QuadraticForm/OrthogonalGroup/Integral/SpinorNorm.lean`), and `TauCeti.QuadraticMap.OrthogonalCompactOpens.localSpinorNormImage`, `adelicSpinorNorm`, `adelicSpinorNorm_apply`, `adelicSpinorKernel` and `finiteAdelicSpinToSpecialOrthogonal` (`TauCeti/NumberTheory/QuadraticForm/OrthogonalGroup/SpinorNormImage.lean`, `AdelicSpinorNorm.lean` and `FiniteAdelic.lean`), all used by 2.4; `TauCeti.WittRing`, `TauCeti.WittGrothendieckRing`, `QuadraticMap.scharlauTransfer`; `CategoryTheory.Functor.IsInvolutiveDual` and `CategoryTheory.Functor.dualityEquivalence`; `TauCeti.ExactStructure`, `TauCeti.ExactStructure.IsConflationExact`, `TauCeti.ExactStructure.op`, `TauCeti.ExactStructure.split`, `TauCeti.ExactK0`, `TauCeti.ExactK0.of`, `TauCeti.ExactK0.of_conflation`, `TauCeti.ExactK0.map`; the module `TauCeti.NumberTheory.GeometryOfNumbers.LatticePointCount`; `TauCeti.BinaryQuadraticForm` with its `SL(2, ℤ)` action, `TauCeti.BinaryQuadraticForm.posDef`, `TauCeti.IsReducedForm`, `TauCeti.reducedForms`, `TauCeti.hurwitzClassNumber` and `TauCeti.hurwitzClassNumber_eq_finsum`, which identifies `H(D)` with the class count weighted by `2/|Stab|` (used by 4.3); `TauCeti.cohomologicalDimensionAt` (used by 6.10); `TauCeti.IntegralLattice.IsUnimodular`, the signature congruence `TauCeti.IntegralLattice.eight_dvd_sigPos_sub_sigNeg_of_isUnimodular` (`TauCeti/LinearAlgebra/IntegralLattice/Milgram.lean`), and `TauCeti.IntegralLattice.typeE₈RootLattice` with `TauCeti.IntegralLattice.isEven_typeE₈RootLattice` and `TauCeti.IntegralLattice.isUnimodular_typeE₈RootLattice` (`TauCeti/LinearAlgebra/IntegralLattice/RootLattice/TypeE/Basic.lean`), used by 6.8. The localizations `QuadraticForm.atFinitePlace` and `QuadraticForm.atRealPlace` of a quadratic form over a number field, Hilbert reciprocity `TauCeti.hilbertSymbol_productFormula`, the sign prescription `TauCeti.NumberField.QuadraticForm.exists_hilbertSymbol_eq_ite` and weak approximation `TauCeti.GlobalNumberFields.weakApproximation_denseRange` are used by 2a.1 and 2a.2.

At the Tau Ceti pin, §6.8a uses `TauCeti.DGCategory`, `TauCeti.dgHomComplex`, `TauCeti.DGHom`, `TauCeti.dgComp` and `TauCeti.dgDifferential_dgComp` from `TauCeti/CategoryTheory/DG/Basic.lean`; `TauCeti.DGCategoryData.toDGCategory`, `TauCeti.DGCategoryData.ofKeller` and `TauCeti.DGCategoryData.equivDGCategory` from `DG/HomComplexData.lean`; native `CategoryTheory.EnrichedFunctor` and its `CategoryTheory.EnrichedFunctor.mapDGHomotopyCategory` from `DG/Functor/Basic.lean`, with the induced map of DG natural transformations `TauCeti.DGNatTrans.mapDGHomotopyCategory` from `DG/NaturalTransformation.lean`; and `TauCeti.dgComp_op` from `DG/Opposite/Basic.lean`. Closed and homotopy categories, DG natural transformations and full subcategories are supplied by `DG/ClosedCategory.lean`, `DG/HomotopyCategory.lean`, `DG/NaturalTransformation.lean` and `DG/FullSubcategory.lean`. The signed Hom complexes of cochain complexes are Mathlib's `CochainComplex.linearHomComplex` (`Mathlib/Algebra/Homology/HomotopyCategory/HomComplex.lean`), with Tau Ceti's functoriality and composition maps on them (`TauCeti/Algebra/Homology/LinearHomComplex/Basic.lean`, `Composition.lean`), their enrichment `TauCeti.linearHomComplexEnrichedCategory` (`TauCeti/Algebra/Homology/LinearHomComplex/Enrichment.lean`) and the comparison of composition `TauCeti.dgComp_linearHomComplex` (`TauCeti/CategoryTheory/DG/CochainComplex/Basic.lean`). These declarations are consumed directly.

### From DGAInfinity and EnhancedDerivedSheaves

[DGAInfinity](../DGAInfinity/README.md) Layers 0–1 supply signed Hom/tensor calculus and native DG enrichment; the Hom, DG functor, H⁰ and opposite portions listed above are implemented at the pin. Its Layer 5 supplies finite twisted complexes, the normalized shifted-Hom comparison, shifts and cones, the pretriangulated envelope and its triangulated H⁰, and the perfect/Karoubi envelope. Layers 6–7 supply quasi-equivalence invariance and the DG quotient/Verdier comparison. Over a general commutative coefficient ring R, use the homotopically flat replacement of Layer 7; the unreplaced quotient is used only with its stated Hom-flatness hypotheses. The consumers are §6.8a and the arrow/cone constructions of §6.10.1; neither A-infinity nor Hochschild theory is required.

[EnhancedDerivedSheaves](../EnhancedDerivedSheaves/README.md) E0.6 supplies the generic DG nerve, its H⁰ and Dold–Kan mapping-space comparisons, and its stable shift/cone comparison on DG categories of complexes closed under these operations. Its cohomological-to-homological reindexing and factor-order braiding are retained. Section 6.8a owns the perfect-module specialization, coefficient duality, spectrum realization and hermitian comparisons on this substrate.

### From TauCetiRoadmap.SuccessiveMinima

0.1.1–0.1.3 supply the Gram–Hadamard bounds `orthonormal_coordinate_hadamard`, `hermitian_gram_hadamard` and `gram_uniform_bound`, and 0.2.1 supplies `exists_integral_basis_same_flag` on a finite-dimensional real normed space, with the fullness of the lattice derived. Layer 1 supplies the body minima `successiveMin` (1.1); `successiveMin_le_iff_finrank` (1.4), whose pinned form `ZLattice.successiveMin_le_iff_finrank` 1.2.14 uses; `exists_successiveMin_witnesses` (1.5), used by 4.4.3; `successiveMin_smul_body` (1.8) and `successiveMin_linearEquiv` (1.9), used by 4.4.13; and `successiveMin_first_le_iff` (1.10), used by 4.4.1 and 4.4.2. 2.1.4 supplies `minkowski_second_lower`, 2.1.5–2.1.6 its box and cross-polytope sharpness, and 2.2.2 `minkowski_linear_forms`. Every minimum is taken for a discrete full lattice and a convex body with `0` in its interior; central symmetry is assumed exactly where SuccessiveMinima assumes it.

### From TauCetiRoadmap.QuadraticFormInvariants

Layer 0 (square classes and the diagonal calculus), used by 2.12.2; Layer 1 (hyperbolic decomposition, reflection generation and Witt cancellation over fields of characteristic not `2`), used by 2.1.1 and 2.12.2; Layer 2 (quaternion algebras and the standard involution), used by 2.8; Layer 3 (rank, determinant and signed discriminant with the `q = B(x,x)/2` scaling), used by 2.1.2; Layer 4 (the Witt ring), used by 6.4.2a; Layer 5 (Hasse and Clifford invariants as Brauer classes), used by 2.1.4 and 3.3.7; Layer 6 (the local Hilbert symbol and Hasse invariant, §6C, and classification over a nonarchimedean local field by dimension, discriminant and Hasse invariant), used by 2.1.5, 2.4, 3.3.7 and, for the finiteness of local Witt groups, 6.12; Layer 9 (the Scharlau transfer and its change-of-functional theorem in the quadratic case), used by 2.9.6. What is assumed is exactly the field statements; no integral consequence is read into them.

### From TauCetiRoadmap.GlobalQuadraticForms

Layer 4 (4.1, item 3: the Tau Ceti inputs for number fields in every universe, among them the localized product formula and the sign prescription with a prescribed second argument; 4.3: the quadratic Hasse norm adapter), used by 2a.1–2a.3; Layer 5 (`TauCetiRoadmap.GlobalQuadraticForms`, Hasse–Minkowski isotropy over a number field), used by 2.1.6; Layer 6 (local-to-global isometry of regular forms; 6.3, Hasse–Minkowski isometry), used by 2.1.7, 2.4.1 and 2a.1, and its 6.1 in a Check of 2a.1; §8.3 (injectivity of the global-to-local map of Witt rings `TauCeti.WittRing.globalToLocal`), used by 6.12. None of them supplies an integral isometry.

### From Completed/IntegralLattices and TauCetiRoadmap/IntegralLattices

Completed Layer 1 (the `ℤ`-carrier with a symmetric rational form), Layer 2 (duality and the discriminant group) and Layer 4 (overlattices and isotropic subgroups) are the three comparison targets of 2.3; IntegralLattices milestones 2A–2C, 2G, 3A, 3F, 4C and 7A are the `ℤ`-cases that the variants of 2.2.2, 2.4.1, 2.4.5, 3.3.1–3.3.3 and 3.4.1 cite; the squared-norm successive minima of 1.2 are the pinned Tau Ceti declarations listed under *From Tau Ceti*. IntegralLattices Layer B supplies, for the negative discriminants used in 4.3, the proper classes of primitive positive definite binary forms and their bijection with `Pic` of the imaginary quadratic order (B2), the unit groups `w(D) = #𝒪_Dˣ` (B4) and reduction with the class number `h(D)` (B5).

### From RepresentationTheory/SpinRepresentations

The Pin and Spin groups and the spin double cover `Spin(q) → SO(q)` (RepresentationTheory/SpinRepresentations Layer 2) are consumed by 2.4.5. The spinor norm on `O(Q)` and `SO(Q)`, the identification of the Spin image with its kernel, the local and real images and the finite adelic norm over `ℚ` are the Tau Ceti declarations named under *From Tau Ceti*; no surjectivity of `Spin → SO` on local points is assumed.

### From AdelicAlgebraicGroups

Its Layers AA.1–AA.3 and its AA.4.2: AA.1 (finite adelic points of a linear algebraic group with the restricted-product topology, and the induced map of adelic points along a homomorphism), used by 2.4; AA.2 (compatible Haar measures on local factors, quotient measures and `L²` of the quotient), used by 3.3.4; AA.3 (reduction domains, finite volume of `G(K)\G(𝔸)` for semisimple `G`, and the quotient topology of `SL_n(ℝ)/SL_n(ℤ)`), used by 3.3.2, 3.3.4 and 4.6.1, and its *class-number-finite* (AA.3.4) by 2.4.7. No Tamagawa number is read off from these. AA.4.2 (*strong-approximation-sufficiency*) is used by 2.4.7, and through it by 2.4.8.

### From TauCetiRoadmap.GrothendieckEulerForms

Layer 0 (intrinsic exact structures, conflation-exact functors, biproduct conflations, the opposite exact structure), used throughout Layer 6; Layer 2 (exact Grothendieck groups), used by 6.4 and 6.1.2.

### From GeneralAlgebraicKTheory

[GeneralAlgebraicKTheory](../GeneralAlgebraicKTheory/README.md) §§1.1–1.6, 2.1–2.6, 5.2–5.11 and 11.5–11.16 supply the categorical realization, Quillen A/B, exact-category Q/S and nonconnective constructions used under the aliases of §§6.1.1–6.1.5. Sections 3.1–3.5, 3.12, 10.10–10.11 and 12.10 supply the ring, plus/Q and Bass/Schlichting models for `ringKTheoryModels` and `plusConstructionComparison`; §§4.7–4.8 supply `finiteFiltrationKDevissage`; §§13.8a–13.8c supply the ordinary BU/Adams, Brauer-lift and `finiteFieldKGroups` branch of §6.10, which compares their BU/Bott conventions with TopologicalKTheory through the consumer spelling `bottAdamsOperations`. Its §1.7 compares its K-theory diagrams with the supplied sequential/symmetric spectra. Section 6.1a transports them further to the common abstract spectrum category used for hermitian K-theory.

The supplier uses finite projective left modules. Section 6.1.7 applies it to `Rᵐᵒᵖ` and retains the dualization and `K(C^op)≃K(C)` comparisons, inverse transpose, π₀/π₁/π₂, stabilization and Morita maps. Its Laurent convention is `∂[t]=[R]`. With the same ordered Milnor charts, AlgebraicKTheory's `M(u)={(a,b) | uπ₁(a)=π₂(b)}` is the supplier's patch at `α=u⁻¹`, so `δ([u])=∂([u⁻¹])=−∂([u])`. These comparisons are part of the adapter, including its localization boundaries. GeneralAlgebraicKTheory §1.5 exports acyclic plus maps and uniqueness under the source; the arbitrary-target factorization and the H-space recognition used in §6.10 are StableHomotopyKTheory §§3.25, 3.28 and 4.14.

### From AlgebraicKTheory

AlgebraicKTheory A0 supplies the idempotent/matrix realization of Tau Ceti's native finite-projective category and extension of scalars; A1 supplies stable GL and its perfect elementary subgroup; A2 supplies matrix K₁ and its projective-automorphism presentation; A5 supplies the stable Steinberg central extension and its kernel K₂. Section 6.1.7 and `plusConstructionComparison` compare these with GeneralAlgebraicKTheory's supplied ordinary models, before A5's downstream comparison to a higher spectrum. A6 supplies the first-to-second Milnor patching boundary, transported at the inverse clutching parameter as above. None of A0–A2, A6 or the Steinberg construction depends on the higher comparison. Thus low-degree constructions precede the shared higher-ring comparisons, which precede Whitehead/assembly consumers.

The category is `P(R) = (TauCeti.finiteProjectiveModules Rᵐᵒᵖ).FullSubcategory`, with `TauCeti.finiteProjectiveModulesExactStructure Rᵐᵒᵖ`; the native theorem `TauCeti.finiteProjectiveModulesExactStructure_eq_split` identifies its conflations as split. Right modules are left modules over `Rᵐᵒᵖ`, matrices act on columns on the left, and extension is the supplier's balanced `P ⊗_R S` for every unital ring map, without a flatness hypothesis. Its opposite-ring adapter compares with left modules, including inverse transpose on automorphisms and the contravariant-to-covariant K-theory comparison. GrothendieckEulerForms Layers 1–2 and the native split/exact K₀ comparison supply the categorical degree-zero engine.

### From Completed/AlgebraicCodingTheory

Layer 6 (Construction A with its exact index, duality and parity hypotheses), used by 4.7.1.

### From RepresentationTheory/LieGroups and LieHighestWeight

RepresentationTheory/LieGroups Layer 2 supplies closed matrix subgroups and the Lie algebras of `SL_n` and `SO(p,q)`, Layer 4 the correspondence between connected subgroups and Lie subalgebras, and Layer 9 Cartan/KAK, restricted roots and root subgroups for 4.2; their Lie-theoretic carriers do not supply measure rigidity. RepresentationTheory/LieHighestWeight Layer 0 (`sl₂`-modules) and Layer 5 (complete reducibility) are used by 4.2 and 4.3.

### From TauCetiRoadmap.DifferentialGeometry

Layer 12, item 12.1, supplies pullback and product Riemannian metrics; item 12.4 supplies `DifferentialGeometry.riemannianDensity` and `DifferentialGeometry.integral_riemannianVolume_eq_integralDensity`, over Tau Ceti's measure `TauCeti.riemannianVolume`. IntegralLattices §7E supplies the compact SO sphere-submersion and Euclidean volume product. Section 3.3 compares its skew-orthonormal density with the pinned mass gauge using these manifold measures.

### From TauCetiRoadmap.ReductiveGroups and ReductiveGroupsPartII

ReductiveGroups Layer 9 supplies the explicit pinned Chevalley–Demazure group scheme over Z for a root datum, its split torus, base change and root subgroup maps. In 3.3 the SO toral basis is obtained from a basis of its full cocharacter lattice, not just the coroot lattice. The conversion to the real skew basis and the arithmetic comparison of the resulting differential are the additional targets here. ReductiveGroupsPartII Layer RG2.3 (RG2.3.1 smooth affine models and their closures, RG2.3.3 Bruhat–Tits and parahoric group schemes) supplies the general smooth affine and parahoric models used for the maximal-lattice stabilizers of 3.3. ReductiveGroups 9D.1 supplies the unitary group `U(V)` of a hermitian space over a quadratic field extension, its special unitary group `SU(V)`, a simply connected semisimple form of `SL_n`, the norm-one torus `U(1)` and `det : U(V) → U(1)`, used by 2.4.7 and 2.4.8. ReductiveGroups §§9B.6–9B.7, with the conventions for §§9B.5–9B.8 (nondegeneracy by the Gram determinant or half-discriminant), supply for a nondegenerate quadratic module over a ring the group scheme `SO(q)`, with `det = (−1)^(D_q)` for the Dickson invariant `D_q` in even rank, the exact sequence `1 → 𝔾_m → GSpin(q) → SO(q) → 1` of fppf sheaves, and on field points of characteristic not 2 the class of the Clifford norm as the spinor norm; 2.10 uses them over a local domain.

### From TauCetiRoadmap.SchemeAndStackFoundations

§2.11 (`hilbert90`: `H¹_fppf(X, 𝔾_m) = Pic(X)` for every scheme `X`), used by 2.10 for `X = Spec A` with `A` local, where `Pic(A) = 0`.

### From RealAlgebraicGeometry, ClassFieldTheory and ProfiniteCohomology

Section 4.2 uses RealAlgebraicGeometry Layer 6 cylindrical decomposition, with the cell connectedness that rests on Layer 5's `stack_connected`, to see that a real algebraic set has finitely many connected components. ClassFieldTheory Layer 5 (local cohomological dimension and duality), Layer 11 (the global class formation) and its Hilbert 90 are used by 3.3; its Layer 6 (§6.1, finite local reciprocity: `localArtinEquiv`, with `localArtinMap_unit_of_unramified` and `localArtinMap_eq_frobenius_pow_valuation`) gives the norm index two of a quadratic extension of nonarchimedean local fields and the norms of an unramified one, used by 2.7.6 and 2.12.3; 6.10 receives local and global duality over number fields only through ArithmeticGaloisDuality. ProfiniteCohomology Layers 4 and 11 (the finite-quotient description and cohomological dimension `cd_p`) are used by 6.10.

### From TauCetiRoadmap.ThetaSeries

ThetaSeries owns Poisson summation on a lattice, the real model, and theta series; most of what this roadmap uses from it is at the Tau Ceti pin and is consumed under the pinned names listed under *From Tau Ceti*. Layer 1A is `SchwartzMap.tsum_eq_tsum_dual_fourier` for a full lattice in a finite-dimensional real inner-product space with the canonical volume and Mathlib's Fourier transform `𝓕 f y = ∫ f x e(−⟪x, y⟫)`, so that the dual-side character is `e(+⟪v, m⟫)`, with the even-function form `SchwartzMap.tsum_eq_tsum_dual_fourier_of_even`; 1E is `ZLattice.summable_poisson_left` and `ZLattice.summable_poisson_right`; 1F is the Schwartz Gaussian `SchwartzMap.gaussian`, `x ↦ exp(−b‖x‖²)` for `Re b > 0` (the theta Gaussian `exp(π i τ ‖x‖²)` at `b = −π i τ`), with the transform `TauCeti.fourier_cexp_pi_mul_I_mul_norm_sq_mul`; the dual is `ZLattice.dual L = LinearMap.BilinForm.dualSubmodule (innerₗ E) L`. Layer 2C's reciprocal covolume for the inner dual is `ZLattice.covolume_dual`, transported to real spans by §0.3.2. Layer 2D's real model of a positive definite `TauCeti.IntegralLattice`, with `‖x‖² = B(x, x)`, is `TauCeti.IntegralLattice.realModel`, and 2G's shells and representation numbers are identified with Tau Ceti's. Layer 3's `thetaSeries L τ = Σ_{v ∈ L} exp(π i τ ‖v‖²)` and `thetaCoset L γ τ` on the upper half-plane are `ZLattice.thetaSeries` and `ZLattice.thetaCoset`, with summability `ZLattice.summable_thetaSeries`, holomorphy `ZLattice.mdifferentiable_thetaSeries`, rescaling `ZLattice.thetaSeries_smul`, the expansion `ZLattice.IsEven.hasSum_thetaSeries_qParam` in `exp(2π i τ)` for an even lattice and `ZLattice.IsIntegral.hasSum_thetaSeries_qParam_two` in `exp(π i τ)` for an integral one. The product formula for orthogonal sums (ThetaSeries 3D, `Θ_{L ⊕ M} = Θ_L · Θ_M`) is not at the pin and is consumed from ThetaSeries. The exponent is `π i τ ‖v‖² = π i τ B(x, x) = 2π i τ q(x)` with `q(x)=B(x,x)/2`: an odd integral bilinear lattice can have half-integral q-values, and only an even lattice has an expansion in integral powers of `exp(2π i τ)`. 3.4 and 4.4 specialise this material; half-integral weight, the harmonic ternary theta series, Duke's application and the Gaussian transference estimates are built here.

### From TauCetiRoadmap.LFunctions

Layer 3 supplies `dedekindZetaC K`, meromorphic with a single simple pole at `1` and equal to Mathlib's `NumberField.dedekindZeta K` on `Re s > 1` (`dedekindZetaC_eq`), and `completedDedekindZeta K`, equal to `|d_K|^{s/2} Γ_ℝ(s)^{r₁} Γ_ℂ(s)^{r₂} ζ_K(s)` on `Re s > 1` (`completedDedekindZeta_eq`), with the functional equation `completedDedekindZeta_one_sub` off `0` and `1`, and the passage from half-plane identities to germs and to values off `{0, 1}` (`eventuallyEq_of_meromorphic_of_eqOn_halfPlane`, `eq_of_meromorphic_of_eqOn_halfPlane`). Layers 0 and 3 also supply the Dedekind card `dedekindZetaData K`, its Gamma product `(dedekindZetaData K).gammaFactor` and the conductor/Gamma multiplier of its completion (`HasDirichletAgreement.completes`), which 3.3 uses directly. Layer 5 supplies the finite-order Hecke L-function of a ray-class character and its meromorphic continuation, used for the quadratic character `η_{E/K}` of the even-rank case. The only consumer is the conversion in 3.3 of the negative-integer zeta values of Gan–Hanke–Yu's mass formula into the positive-integer values of 3.3.5, together with the relative quadratic quotient.

### From TauCetiRoadmap.StableHomotopyKTheory

StableHomotopyKTheory §3.15 proves that a path-connected H-space is abelian at its unit. Section 3.25 supplies `IsPlusConstruction.lift`: for a connected CW plus map at a perfect normal subgroup P, every map to a connected CW-type space whose π₁-map kills P factors through it uniquely up to homotopy, and a pointed map to a disconnected CW-type target factors through its basepoint component. Section 3.28 supplies the H-space recognition theorem `IsPlusConstruction.hSpaceRecognition`: for a connected CW plus map X→Y with Y abelian and an integral homology isomorphism X→H to a connected CW-type H-space, the map X→H is acyclic and the lift Y→H is a homotopy equivalence under X. Section 4.14 takes AlgebraicKTheory A1's stable general linear group, its elementary subgroup and the finite block-sum map, builds from block sum the coherent H-space multiplication on `BGL(R)⁺`, and states the ring specialization X=BGL(R), P=E(R) of §3.25 for connected targets, retaining the homotopy `g≃h∘f` and natural in ring maps and the opposite-ring comparison. Its plus map is the one GeneralAlgebraicKTheory §1.5 carries, with the same source map and kernel. The factorization and H-space recognition statements in §6.10 `plusConstructionComparison` are aliases of these with the supplied plus map; §6.1.7, with the supplier's §4.15 right/left-module comparison, transports them to the right-projective convention. None of these follows from the simply connected Whitehead theorem, because `BGL(R)⁺` need not be simply connected.

### From TauCetiRoadmap.ArithmeticGaloisDuality

Only the early arithmetic-duality targets are consumed, always with `S` the set of all places of a number field `K`. R02.3.1 supplies `G_{K,S}`, which for this `S` is Mathlib's `Field.absoluteGaloisGroup K` (its Check for `S` the set of all places), and the localisation maps `loc_v : H^r(G_{K,S}, M) → H^r(K_v, M)` with their compatibility under a change of embedding, which it states without Lean names. R02.4.1–R02.4.2 supply `Ext` of discrete modules, Tate's duality for the `S`-idèle classes and the `Ext` groups into the `S`-units and `S`-idèles. R02.4.3, *Poitou–Tate duality and the nine-term exact sequence*, part (c), supplies the bijection `Hʳ(G_{K,S}, M) → ⊕_{v real} Hʳ(K_v, M)` for `r ≥ 3` and finite `M` of order a unit in `R_{K,S}`; its proof obtains `r ≥ 4` from the `Ext` sequence and `r = 3` from the surjectivity of `P²_S(K, M) → H⁰(G_S, M^D)^*`, dual to the injective `β⁰`. R02.4.4, *Cohomological dimension of `G_{K,S}`*, supplies `cd_ℓ(G_{K,S}) ≤ 2` for totally imaginary `K`. `globalHighDegreeRestriction` and `numberField_virtual_cd_two_le` in 6.10 are these statements at all places; no `Ext`, idèle or local duality is proved here, and the Selmer, derived and patching layers of that roadmap are not consumed.

### From GeneralizedCohomology, BordismFormalGroups and EnhancedDerivedSheaves

BordismFormalGroups F6.5, “Coherent model diagrams and stable enhancements”, supplies the common quasicategory limits, colimits and definition of stability; its categorical-model sub-lanes supply functor quasicategories, cores and Spaces. Its quotient/Ind sub-lane supplies stable quotients with their projection, exact-functor universal property and filtered mapping-space formula, and space-valued Ind-completion with exact fully faithful Yoneda, its filtered-colimit universal property and stability. [EnhancedDerivedSheaves](../EnhancedDerivedSheaves/README.md) E0.4 supplies `stable_fibre_cofibre`, `stable_suspension_loop` and `stable_exact_iff`; E0.6 supplies the DG nerve and `dgNerve_shift_cone_comparison` with native triangulated categories. E5:presentability.1 supplies `indCompactComparison`; E5:presentability.2 supplies `spectra`, `stabilization`, `omegaInfinity`, `sigmaInfinity` and `stabilization_stable`. E5:abstract.4 supplies `idemCompletion`, keeping completion separate from the supplied quotient. E5:spectra-comparison supplies `eilenbergMacLane` and `moduleSpectra_equiv_derived`, including units, shifts, derived tensor and mapping spectra.

GeneralizedCohomology G2.8 supplies Γ-objects, their group-completion universal property and Ω-spectrum comparison, and the coherent permutative-category nerve/realization input. Section 6.1.6 supplies the symmetric-monoidal-groupoid adapter and its split-exact hermitian comparison; its Pontryagin-homology localization theorem is an additional statement here. GeneralizedCohomology G3.8–G3.9 supplies tower homotopy limits with Milnor maps and `spectrumDerivedPrimeCompletion`, including the multiplication-cofiber reduction tower, completion unit, universal property and idempotence. EnhancedDerivedSheaves E5:spectra-comparison supplies `symmetricSpectra_equiv_spectra` and `symmetricSpectra_towerComparison`; use them to transport the Γ-space output and the p=2 completion to the common abstract spectrum category, preserving the completion unit and every reduction and projection map.

BordismFormalGroups F6.5, “Local group actions and completion comparisons”, supplies the projective BG-diagram/coherent-action comparison, homotopy orbits and fixed points, the transfer/norm and its Tate cofiber, with restriction, induction and lax monoidal/module naturality. Consume this generic finite-group construction in its item-level order before the chromatic applications; no chromatic vanishing theorem is an input here. Under `symmetricSpectra_equiv_spectra`, the induced equivalence of coherent BC₂-diagram categories carries the actual transfer/norm natural transformation and its cofiber triangle to the abstract category. Its orbit and fixed-point comparisons retain their universal cocones and cones, and its monoidal/module comparisons retain units and actions.

The names `StableInfinityCategory`, `stableIndCompletion`, `Spectrum`, `stableVerdierQuotient` and `stableVerdierMappingSpace` denote these supplied objects and maps, with the smallness, stability and thick-kernel hypotheses of §§6.1a–b. They introduce no independent foundational carriers. This roadmap owns the bounded-t-structure extension `stableIndBoundedTStructure`, the prespectrum comparison `prespectrumToSharedSpectrum`, and the mapping-spectrum adapter `stableMappingSpectrum` into the supplied `spectra`; the Waldhausen infinity-category and hermitian Q/GW/L constructions and their localization theorems, using GeneralAlgebraicKTheory’s ordinary Q/S interfaces; the perfect-projective realization and coefficient/duality comparisons; and the K-theory duality action, algebraic period-two Tate calculation, Poincaré, surgery and arithmetic consumers. The names `groupCompletion`, `C2Spectrum`, `spectrumHomotopyOrbits`, `spectrumHomotopyFixedPoints`, `spectrumNorm`, `spectrumTate` and `spectrumTwoCompletion` specialize the supplied constructions through these comparisons. All spectral functors, coherent C₂ actions and products in Layer 6 use that common codomain.

### From TauCetiRoadmap.TopologicalKTheory

[TopologicalKTheory](../TopologicalKTheory/README.md) T1.6 supplies stable complex Grassmannian classification, with the fixed-rank numerable classifiers and their CW topology; T2.3 and T5 supply exterior operations and their splitting-principle laws; T4.7–T4.8 supplies complex Bott periodicity, the sphere groups and the generator `β=[L]−1` for its tautological line on S² with its chosen ordered suspension. Section 6.10's `bottAdamsOperations` compares these conventions with GeneralAlgebraicKTheory §13.8a's represented KU, rank-zero BU, Adams H-maps and CW/Milnor interface. The ordinary Brauer lift, Frobenius homotopy and finite-field cohomology computation come from its §13.8b; their hermitian applications remain here.

### From TauCetiRoadmap.ProbabilisticAndMetricNumberTheory

[ProbabilisticAndMetricNumberTheory](../ProbabilisticAndMetricNumberTheory/README.md) §4.9a supplies `howe_moore_of_cartan` (coefficient decay for G=KA⁺K whose escaping sequences in A⁺ have contraction groups generating a dense subgroup), `howe_moore` (connected real Lie groups with finite centre and simple Lie algebra) and `moore_ergodicity` (closed noncompact subgroups acting on a lattice quotient), with the Koopman representation of a lattice quotient on its mean-zero `L²`; they are 4.2.1, 4.2.2 and the Howe–Moore input of `maximal_unipotent_ergodicity` (4.2). §4.9b supplies `mahler_relativelyCompact_iff`, Mahler's criterion on `SL_n(ℝ)/SL_n(ℤ)` for every n with the max-norm first minimum; it is 4.5.8, used by 4.2.3 and 4.5.9. §5.1a supplies finite-label entropy and conditional entropy, its README targets labelEntropy and condLabelEntropy, with their chain rule, alphabet bound and additivity for independent labels, stated there in prose and not declared in its Lean file; they are the finite-label case of the partition entropies of 4.2. The four Lean names `howe_moore_of_cartan`, `howe_moore`, `moore_ergodicity` and `mahler_relativelyCompact_iff` are in the namespace `TauCetiRoadmap.ProbabilisticAndMetricNumberTheory.MetricNumberTheory`.

### From TauCetiRoadmap.AnalyticNumberTheoryPartI

[AnalyticNumberTheoryPartI](../AnalyticNumberTheoryPartI/README.md) §2.7, *Quadratic zeta factorization and the residue quotient*, supplies, for a quadratic extension `E/K` of number fields with its primitive quadratic Hecke character `η_{E/K}`, the factorization `ζ_E(s) = ζ_K(s) · L(s, η_{E/K})` on `Re s > 1`, ramified Euler factors included. Section 3.3 uses it, propagated to germs by LFunctions' uniqueness of continuation, to read Gan–Hanke–Yu's `L(1−r, χ)` as the germ quotient of the continued Dedekind zeta functions of `E` and `K`.

### From TauCetiRoadmap.AnalyticNumberTheoryPartII

[AnalyticNumberTheoryPartII](../AnalyticNumberTheoryPartII/README.md) §5.3g, *Local characters, self-dual measures and Fourier inversion*, and §5.3h, *Adelic Schwartz–Bruhat functions and Poisson summation*, supply, for a finite-dimensional vector space `V` over a number field `K` with a nondegenerate bilinear pairing `B`, the adelic Schwartz–Bruhat space `S(V_𝔸)`, the standard character ψ of `A_K/K` together with every nontrivial character of `A_K/K`, each `ψ(a·)` for exactly one `a ∈ K^×`, the self-dual measures, the Fourier transform for `ψ(B(·,·))` with `f̂̂(x) = f(−τx)`, where `B(τx,y) = B(y,x)`, and Poisson summation `Σ_(ξ∈V) f(gξ) = |det g|_𝔸^(−1) Σ_(ξ∈V) f̂(g^*ξ)`, `g^*` the inverse adjoint, for `g ∈ GL(V_𝔸)`. Section 3.3 takes `B` to be the polar pairing of a nondegenerate quadratic form, so `τ = 1`, and builds its rank-one Weil operators on these; the rational splitting is Poisson summation over `V(K)`. Its Lean name `adeleRing_selfDual` (§5.3h, the case `V = K`) is in the namespace `TauCetiRoadmap.AnalyticNumberTheoryPartII`; this roadmap's Lean file states nothing on these carriers.

### From TauCetiRoadmap.GeometricTopology

[GeometricTopology](../GeometricTopology/README.md) Layer 4.3.1 owns the finite quadratic Arf algebra over `𝔽₂`, consumed here under the supplier gap gap:finite-quadratic-arf, the slug TangentialBordism uses for the same algebra. What GeometricTopology must provide (gap:finite-quadratic-arf): for a finite-dimensional `𝔽₂`-space `V` with a quadratic form `q`, a Mathlib `QuadraticMap`, whose polar form is nondegenerate, so that `dim V = 2m` with `m ≥ 0`, the Arf invariant in `𝔽₂` given on a symplectic basis `(a_i, b_i)` by `Σ q(a_i) q(b_i)`, with its independence of the basis, invariance under isometry and additivity on orthogonal sums; the decomposition of `(V, q)` into hyperbolic planes (`xy`, Arf `0`) and anisotropic planes (`x² + xy + y²`, Arf `1`), with dimension and Arf invariant classifying `(V, q)` up to isometry; the zero count `2^(2m−1) + (−1)^Arf · 2^(m−1)` for `m ≥ 1`; and the equivalence of Arf `0` with the existence of an `m`-dimensional subspace on which `q` vanishes. Section 6.8 consumes the classification for the reductions modulo two of Wall's `(−1)`-quadratic forms over `ℤ` (`wallFormGroupArf`) and extends the algebra to every finite field of characteristic two through the trace identification `K/℘(K) ≅ 𝔽₂`; the `𝔽₂` instances of its two Lean headlines are the supplier's statements.

### From TauCetiRoadmap.SieveMethodsAndPrimePatterns

[SieveMethodsAndPrimePatterns](../SieveMethodsAndPrimePatterns/README.md) §0.11a supplies Henk's lattice-point bounds, ending in `SieveLattice.lattice_count_lt_successive_minima`, and Davenport's estimate `SieveLattice.davenport_multiset_estimate` with `SieveLattice.SemialgebraicMultiset`, `SieveLattice.multisetLatticeCount` and `SieveLattice.multisetVolume`, in the namespace `TauCetiRoadmap.SieveMethodsAndPrimePatterns`; they are 4.1.1–4.1.13. Its bodies, zero-based minima `ZLattice.successiveMin` and counts, which include the origin and boundary points, are those of this roadmap.

### Other supplier contracts

The rows specify the inputs and local consumer carriers used in this folder.

| Supplier | Supplied object/result | Consumer | Convention or hypothesis gap |
| --- | --- | --- | --- |
| GeneralAlgebraicKTheory §§1.1–1.6, 2.1–2.6, 5.2–5.11 and 11.5–11.16 | Categorical homotopy, ordinary Q/S and nonconnective K-theory | §§6.1.1–6.1.5 / `quillenQ`, `exactKGroup`, `waldhausenS`, `nonconnectiveKSpectrum` | Consumer aliases on native exact structures, with small-model independence; the hermitian Q/GW constructions remain here. |
| GeneralAlgebraicKTheory §§1.7, 3.1–3.5, 3.12, 10.10–10.11 and 12.10 | Ring models, plus/Q and Bass/Schlichting comparisons | §6.1.7 / `ringKTheoryModels`; §6.10 / `plusConstructionComparison` | Transport left projectives through the opposite ring to right projectives and the common spectrum category; preserve inverse transpose, low-degree maps, Morita and `∂[t]=[R]`. Milnor parameter u is supplied at α=u⁻¹. |
| GeneralAlgebraicKTheory §§4.7–4.8 (the dévissage theorem) | Generic finite-filtration K-dévis­sage | §6.1b / `finiteFiltrationKDevissage` | The finite-length/isotypic adapter retains division-ring coefficients and finite support; the generic layer contraction is supplied. |
| GeneralAlgebraicKTheory §§13.8a–13.8c | BU/Adams, Brauer lift and ordinary finite-field K-groups | §6.10 / `bottAdamsOperations`, `brauerLift`, `brauerLift_homotopyEquivalence`, `finiteFieldKGroups` | Compare the Bott generator, rank-zero component and CW/Milnor conventions; retain the local hermitian and coefficient applications. |
| IntegralLattices §7E / **The archimedean factor** | Sphere fibration and Euclidean compact orthogonal volume product | §3.3 / `orthogonalSkewBasisVolume`, `compactOrthogonalSkewBasisVolume` | Alias the product and its volume theorem with `E_ij−E_ji` orthonormal; the mass-gauge scale and pinned/integral gauge comparisons are additional targets here. |
| BordismFormalGroups F6.5, “Coherent model diagrams and stable enhancements” (stability); EnhancedDerivedSheaves E0.4 and E0.6 / `stable_fibre_cofibre`, `stable_suspension_loop`, `stable_exact_iff`, `dgNerve_shift_cone_comparison` | Stable quasicategory API and native shift/cone comparison | §6.1a / `StableInfinityCategory`, `stableMappingSpectrum`; §6.1b and §6.8a | The bundle is a supplied stable quasicategory; mapping spectra are formed in EnhancedDerivedSheaves' `spectra`, and complex models retain the native shift signs. |
| BordismFormalGroups F6.5, quotient/Ind sub-lane (Ind, exact Yoneda and universal property); EnhancedDerivedSheaves E5:presentability.1 / `indCompactComparison` | Ind construction, exact Yoneda, universal property and compact objects | §6.1a / `stableIndCompletion`, `stableIndBoundedTStructure`; §6.1b / `stableKHeartComparison` | Small stable C; compact objects are Idem(C). The bounded-t-structure extension and compact truncation kernel are proved here. |
| EnhancedDerivedSheaves E5:presentability.2 / `spectra`, `stabilization`, `omegaInfinity`, `sigmaInfinity`, `stabilization_stable` | Common abstract spectrum category and loop-tower stabilization | §6.1a / `Spectrum`, `prespectrumToSharedSpectrum`; all Layer 6 spectral consumers | The prespectrum localization compares to this exact codomain, preserving suspension, fibers/cofibers, mapping spectra and the subsequent coherent actions and products. |
| BordismFormalGroups F6.5, quotient/Ind sub-lane (stable quotient, projection, universal property and mapping formula); EnhancedDerivedSheaves E5:abstract.4 / `idemCompletion` | Stable quotient, exact universal property and filtered mapping formula | §6.1b / `stableVerdierQuotient`, `stableVerdierMappingSpace`, `stableKVerdierLocalization`; §6.8a | The kernel equals A when A is thick; quotient completion is separate. Finite-poset diagram comparison and K/GW localization are proved here. |
| EnhancedDerivedSheaves E5:spectra-comparison / `eilenbergMacLane`, `moduleSpectra_equiv_derived`, `moduleSpectra_equiv_derived_unit` | Symmetric monoidal derived-module realization and mapping spectra | §6.8a / `PerfectDerivedInfinity`, `perfectDerivedHom`, `perfectDual` | Restrict to perfect objects and compare bounded projective Hom complexes, shifts, coefficients, evaluation and duality in the shared spectrum category. |
| GeneralizedCohomology G2.8; EnhancedDerivedSheaves E5:spectra-comparison / `symmetricSpectra_equiv_spectra` | Γ-space group completion, permutative nerve and Ω-spectrum comparison | §6.1.6 / `groupCompletion`, `groupCompletion_pi0` | Adapt symmetric monoidal groupoids to the supplied machine, retaining the universal map and orthogonal-sum coherences; the homology localization and split-exact hermitian comparisons are proved here. |
| BordismFormalGroups F6.5, “Local group actions and completion comparisons”; EnhancedDerivedSheaves E5:spectra-comparison / `symmetricSpectra_equiv_spectra` | Coherent finite-group action, orbit/fixed-point, transfer/norm and Tate-cofiber package | §6.1a / `C2Spectrum`, `spectrumHomotopyOrbits`, `spectrumHomotopyFixedPoints`, `spectrumNorm`, `spectrumTate` | Specialize to C₂ in the common spectrum category, preserving the actual norm map, cofiber triangle and monoidal/module naturality; only the generic sub-lane is consumed. |
| GeneralizedCohomology G3.8–G3.9 / `spectrumDerivedPrimeCompletion`; EnhancedDerivedSheaves E5:spectra-comparison / `symmetricSpectra_towerComparison` | Tower limit, Milnor sequence and derived prime completion | §6.1a / `spectrumTwoCompletion`, `twoAdicEquivalence` | Specialize p=2, preserving the completion unit and the coherent reduction tower with transition induced by (2,id), including its limit projections. |
| TopologicalKTheory T1.6, T2.3/T5 and T4.7–T4.8 | Complex classifiers, λ-laws, Bott theorem, generator and sphere groups | §6.10 / `bottAdamsOperations` | Compare these conventions with GeneralAlgebraicKTheory §13.8a’s represented KU, rank-zero BU, Bott generator and Adams maps, including the CW/Milnor interface. |
| Tau Ceti `ZLattice.dual` and `ZLattice.covolume_dual` (`TauCeti/Algebra/Module/ZLattice/Dual.lean`, `Covolume.lean`), the pinned form of ThetaSeries §2C | Reciprocal inner-dual covolumes of full lattices | §0.3.2 (real-span transport), §0.3.3, §4.4.3 | Canonical intrinsic volume; the transport of a lower-rank lattice into its real span, including rank zero, is the target here; LFunctions §1 / `covolume_dualIdealLattice` already uses this supplier through its volume-preserving Euclidean/mixed equivalence. |
| ComplexTori Milestone 4 / **Torus-level affine algebra**, `cyclicNormHom`, `oneSubPow`, `Rep.FiniteCyclicGroup.normHomCompSub`, `Rep.FiniteCyclicGroup.subCompNormHom` | Period-two norm/difference and zero composites | §6.1a Eilenberg–MacLane Tate computation, through `c2Norm`, `c2Difference` | For every additive commutative group, including 2-torsion, an involutive endomorphism is its own-inverse additive equivalence; difference is 1−σ, obtained by negating Mathlib’s σ−1. Both composites vanish. The spectral transfer is supplied by BordismFormalGroups F6.5 and transported by the shared-spectrum comparison; the algebraic period-two calculation is proved here. |
| LFunctions §0 / `AnalyticLFunctionData.gammaFactor`, §3 / `dedekindZetaData` | Dedekind archimedean product | §3.3 zeta-value conversion | Zero shifts with r₁ real/r₂ complex factors and Mathlib’s factor two in `Gammaℂ`; used as supplied. |
| LFunctions §0 / `HasDirichletAgreement.completes`, §3 / `completedDedekindZeta_eq` | Conductor-power/Gamma multiplier | §3.3 zeta-value conversion | Conductor abs(discr K), exponent s/2, written out where used; comparisons at poles use germs. |
| PivotalSpherical Layer 3 / **The decomposition API** (existence of a decomposition into simples and multiplicities), `SimpleClasses` | Finite simple-isotypic decomposition and division-ring multiplicities | §6.1b / `finiteFiltrationKDevissage` | `finiteSemisimpleIsotypicDecomposition` supplies the additive adapter. Apply the field-linear supplier separately to each isotypic category over Z(End(s)); Hom is right End(s), equivalently left `End(s)^op`. |
| SieveMethodsAndPrimePatterns §0.11a / `SieveLattice.lattice_count_lt_successive_minima`, `SieveLattice.davenport_multiset_estimate` | Henk's lattice-point bounds and Davenport's estimate for bounded-format multiplicities | §§4.1.1–4.1.13 | Same bodies, minima and counts; Henk's strict bound needs d≥2. |
| ProbabilisticAndMetricNumberTheory §4.9a / `howe_moore_of_cartan`, `howe_moore`, `moore_ergodicity` | Howe–Moore in abstract Cartan form and for simple Lie groups; Moore ergodicity | §§4.2.1–4.2.2; §4.2 / `maximal_unipotent_ergodicity` | Lie groups are `LieGroup J ∞` with simple `LeftInvariantDerivation J L`; strong continuity is an explicit hypothesis; no noncompactness hypothesis, since decay along `cocompact` is vacuous on a compact group. |
| ProbabilisticAndMetricNumberTheory §4.9b / `mahler_relativelyCompact_iff` | Mahler's compactness criterion on `SL_n(ℝ)/SL_n(ℤ)` | §4.5.8; §4.2.3, §4.5.9 | Every n and the max norm on ℝⁿ; Euclidean and max-norm first minima differ by at most the factor √n, so a uniform lower bound in one is one in the other. |
| ProbabilisticAndMetricNumberTheory §5.1a (finite-label entropy and conditional entropy, README targets labelEntropy and condLabelEntropy) | Finite-label entropy and conditional entropy, chain rule, alphabet bound, independence additivity | §4.2 / `countablePartitionEntropy`, `conditionalPartitionEntropy` | Finite labels, natural logarithms, zero-mass cells contribute zero; the countable entropies of 4.2 restrict to these on finite labels. |
| GeometricTopology Layer 4.3.1 / gap:finite-quadratic-arf | Finite quadratic Arf algebra over `𝔽₂`: invariant, decomposition, classification by dimension and Arf, zero counts, Lagrangian criterion | §6.8 / `wallFormGroupArf`; the `𝔽₂` instances of `finiteArfInvariant_eq_zero_iff_exists_lagrangian` and `quadraticMap_equivalent_iff_finiteArfInvariant` | Native `QuadraticMap` with nondegenerate polar form; §6.8 adds the extension to `𝔽_{2^e}` through the trace. |
| AnalyticNumberTheoryPartI §2.7 (quadratic zeta factorization) | `ζ_E = ζ_K · L(s, η_{E/K})` on `Re s > 1` for a quadratic extension `E/K` | §3.3 zeta-value conversion | Ramified Euler factors included; extended to germs by LFunctions' uniqueness of continuation, with LFunctions Layer 5's continued Hecke L-function. |
| AnalyticNumberTheoryPartII §§5.3g–5.3h / `adeleRing_selfDual` | Adelic Schwartz–Bruhat space `S(V_𝔸)`, characters of `A_K/K`, self-dual measures, Fourier transform for a nondegenerate pairing, Poisson summation | §3.3 / `quadraticWeilOperators`, `quaternionAdjointTamagawa` | Polar pairing of Q, which is symmetric, so two transforms give `φ(−x)`; every nontrivial character of `A_K/K` gives the same self-dual measure on `V_𝔸`; Poisson summation over `V(K)` is the rational splitting. |

## References

Locators in the layers refer to the following editions.

- **Couveignes, *Enumerating number fields*** — Jean-Marc Couveignes, *Enumerating number fields*. Annals of Mathematics 192 (2020), 487–497. https://annals.math.princeton.edu/wp-content/uploads/annals-v192-n2-p04-s.pdf
- **Horesh–Karasik 2023** — Tal Horesh and Yakov Karasik, *Equidistribution of primitive lattices in `R^n`*. The Quarterly Journal of Mathematics 74 (2023), 1253–1294, DOI 10.1093/qmath/haad008; version of record deposited at ISTA. https://research-explorer.ista.ac.at/download/14717/14720/2023_QuarterlyJourMath_Horesh.pdf
- **Horesh–Karasik, arXiv v2** — Tal Horesh and Yakov Karasik, *Equidistribution of primitive lattices in `R^n`*. arXiv:2012.04508v2, 28 October 2021; superseded by the 2023 published text. https://arxiv.org/pdf/2012.04508v2
- **Evertse, *Geometry of numbers*** — Jan-Hendrik Evertse, *Diophantine approximation, Chapter 2: Geometry of numbers*. Author-hosted dio19-2.pdf linked by the Fall 2023 course page. https://pub.math.leidenuniv.nl/~evertsejh/dio19-2.pdf
- **Henk, *Successive minima and lattice points*** — Martin Henk, *Successive Minima and Lattice Points*. arXiv:math/0204158v1 (12 April 2002), seven-page preprint. Author bibliography lists Rend. Circ. Mat. Palermo (2), Suppl.70 (2002), 377–384. https://arxiv.org/pdf/math/0204158v1
- **Lenstra–Lenstra–Lovász 1982** — A. K. Lenstra, H. W. Lenstra, Jr., L. Lovász, *Factoring polynomials with rational coefficients*. Math. Ann. 261 (1982), 515–534; scanned academic mirror with reprint folios 27–46. https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Lovasz/LovaszLenstraLenstrafactor.pdf
- **Voight, *Quaternion algebras*** — John Voight, *Quaternion algebras*. Author post-publication v.1.0.7u, 5 August 2026. https://jvoight.github.io/quat-book.pdf
- **Li–Zhang, *Kudla–Rapoport cycles*** — Chao Li, Wei Zhang, *Kudla–Rapoport cycles and derivatives of local densities*.  https://arxiv.org/pdf/1908.01701v3
- **Wall, *Surgery on Compact Manifolds*** — C. T. C. Wall, *Surgery on Compact Manifolds*, second edition, edited by A. A. Ranicki, Mathematical Surveys and Monographs 69, American Mathematical Society, 1999.
- **Ranicki, *Foundations of algebraic surgery*** — Andrew Ranicki, *Foundations of algebraic surgery*, lectures at the ICTP Summer School on High-dimensional Manifold Topology, Trieste, 2001. arXiv:math/0111315v1.
- **Elman–Karpenko–Merkurjev** — Richard Elman, Nikita Karpenko, Alexander Merkurjev, *The Algebraic and Geometric Theory of Quadratic Forms*, American Mathematical Society Colloquium Publications 56, 2008; the locators refer to the authors' final manuscript at https://www.math.ucla.edu/~merkurev/Book/Kniga-final/Kniga.pdf.
- **Cameron, *Projective and Polar Spaces*** — Peter J. Cameron, *Projective and Polar Spaces*, second edition, author's web version, 2000, Chapter 6, *Polar spaces*. https://webspace.maths.qmul.ac.uk/p.j.cameron/pps/pps6.pdf
- **Kervaire–Milnor 1963** — Michel A. Kervaire, John W. Milnor, *Groups of homotopy spheres: I*. Ann. of Math. 77 (1963), 504–537.
- **Last–Penrose** — Günter Last, Mathew Penrose, *Lectures on the Poisson Process*. Cambridge University Press, 2017; the page locators refer to the authors' version at https://stoch.math.kit.edu/img/Last/lastpenrose2017.pdf.
- **Ranicki 1981** — Andrew Ranicki, *Exact sequences in the algebraic theory of surgery*, Mathematical Notes 26, Princeton University Press, 1981, §4.3, pp.418–420, Proposition 4.3.1 and its proof. https://www.maths.ed.ac.uk/~v1ranick/books/exact.pdf
- **Schlichting, *Hermitian K-theory of exact categories*** — Marco Schlichting, *Hermitian K-theory of exact categories*.  https://webhomes.maths.ed.ac.uk/~v1ranick/papers/schlicht.pdf
- **Schlichting, *Hermitian K-theory, derived equivalences and Karoubi’s fundamental theorem*** — Marco Schlichting, *Hermitian K-theory, derived equivalences and Karoubi’s Fundamental Theorem*. arXiv:1209.0848v3, 7 September 2016. https://arxiv.org/pdf/1209.0848v3
- **Calmès–Dotto–Harpaz–Hebestreit–Land–Moi–Nardin–Nikolaus–Steimle III** — Baptiste Calmès, Emanuele Dotto, Yonatan Harpaz, Fabian Hebestreit, Markus Land, Kristian Moi, Denis Nardin, Thomas Nikolaus, Wolfgang Steimle, *Hermitian K-theory for stable infinity-categories III: Grothendieck–Witt groups of rings*. arXiv:2009.07225v4, 27 April 2026. https://arxiv.org/pdf/2009.07225v4
- **Duke 1988** — W. Duke, *Hyperbolic distribution problems and half-integral weight Maass forms*. Published-layout author copy, Invent. Math. 92 (1988), 73–90. https://www.math.ucla.edu/~wdduke/preprints/hyperbolic.pdf
- **Benoist, *Arithmeticity of discrete subgroups*** — Yves Benoist, *Arithmeticity of discrete subgroups*.  https://www.imo.universite-paris-saclay.fr/~yves.benoist/prepubli/19ArithmeticityLectures.pdf
- **Morris, *Introduction to arithmetic groups*** — Dave Witte Morris, *Introduction to Arithmetic Groups*.  https://arxiv.org/pdf/math/0106063v6
- **Regev, *Transference theorems* (lecture 11)** — Oded Regev; scribe Elad Verbin, *Transference Theorems, Lattices in Computer Science, Lecture 11*. Fall 2004, author-hosted lecture notes. https://cims.nyu.edu/~regev/teaching/lattices_fall_2004/ln/transference.pdf
- **Dutour Sikirić–Schürmann–Vallentin 2009** — Mathieu Dutour Sikirić, Achill Schürmann, Frank Vallentin, *Classification of eight-dimensional perfect forms*. Electron. Res. Announc. Amer. Math. Soc. 13 (2007), 21–32; arXiv:math/0609388v3, 20 November 2009, the version read. https://arxiv.org/pdf/math/0609388v3
- **Aggarwal–Stephens-Davidowitz 2019** — Divesh Aggarwal; Noah Stephens-Davidowitz, *An improved constant in Banaszczyk’s transference theorem*. arXiv:1907.09020v1, 21 July 2019. https://arxiv.org/pdf/1907.09020v1
- **Kirschmer, *One-class genera of maximal integral quadratic forms*** — Markus Kirschmer, *One-class genera of maximal integral quadratic forms*. Author preprint, June 2013. https://www.math.rwth-aachen.de/~Markus.Kirschmer/papers/maxgen.pdf
- **Mahler 1946** — Kurt Mahler, *On lattice points in n-dimensional star bodies I. Existence theorems*. Published-layout archival copy, Proc. Royal Society A 187 (1946), 151–187. https://carmamaths.org/resources/mahler/docs/090.pdf
- **Schulze-Pillot, *Lecture notes on quadratic forms*** — Rainer Schulze-Pillot, *Lecture notes on quadratic forms and their arithmetic*. arXiv:2008.12847v2, 21 March 2021. https://arxiv.org/pdf/2008.12847
- **Voight, *Identifying the matrix ring* (2012)** — John Voight, *Identifying the matrix ring: algorithms for quaternion algebras and quadratic forms*. arXiv:1004.0994v2, 30 April 2012. https://arxiv.org/pdf/1004.0994
- **Emery–Kim 2022** — Vincent Emery and Inkang Kim, *Quaternionic hyperbolic lattices of minimal covolume*. Version of record, Forum of Mathematics, Sigma 10 (2022), e68, pp.1–19; DOI 10.1017/fms.2022.43. https://www.cambridge.org/core/services/aop-cambridge-core/content/view/FB96042ED962BAA031D1F39C7A8AA012/S2050509422000433a.pdf/quaternionic-hyperbolic-lattices-of-minimal-covolume.pdf
- **Kurinczuk–Skodlerack–Stevens** — Robert Kurinczuk, Daniel Skodlerack and Shaun Stevens, *Endo-parameters for p-adic classical groups*. arXiv:1611.02667v3, 31 August 2020. https://arxiv.org/pdf/1611.02667
- **Voight, *Identifying the matrix ring* (2019 revision)** — John Voight, *Author revision, 21 May 2019, 38 physical pages*.  https://jvoight.github.io/articles/quatalgs-051919.pdf
- **Voight, *Identifying the matrix ring*, errata** — John Voight, *Author errata, 21 May 2019, two pages*. Algorithm 3.22 correction, no Example 3.14 correction. https://jvoight.github.io/articles/quatalgs-errata.pdf
- **Quillen, *Higher algebraic K-theory I*** — D. Quillen, in *Algebraic K-theory I*, Lecture Notes in Mathematics 341 (1973), 85–147.
- **Waldhausen, *Algebraic K-theory of spaces*** — F. Waldhausen, in *Algebraic and geometric topology*, Lecture Notes in Mathematics 1126 (1985), 318–419.
- **Gan–Hanke–Yu 2001** — Wee Teck Gan, Jonathan Hanke and Jiu-Kang Yu, *On an exact mass formula of Shimura*. Duke Mathematical Journal 107 (2001), 101–133. Author-hosted published-layout copy. https://web.math.princeton.edu/~jonhanke/Web-02/Mass-Formula-of-Shimura/shimura-mass.pdf
- **Schlichting, *Higher Algebraic K-Theory*** — Marco Schlichting, *Higher Algebraic K-Theory (After Quillen, Thomason and Others)*, lecture notes, §§2.4.3–2.4.6, printed pp.181–183. https://warwick.ac.uk/fac/sci/maths/people/staff/marco_schlichting/research/sedanosln2008.pdf
- **Skodlerack–Stevens** — Daniel Skodlerack and Shaun Stevens, *Intertwining semisimple characters for p-adic classical groups*, accepted manuscript, §4, Theorem 4.4 and proof, pp.13–14. https://ueaeprints.uea.ac.uk/id/eprint/60983/1/Xin_manucript_2016.pdf
- **Schlichting, *Delooping the K-theory of exact categories*** — M. Schlichting, Topology 43 (2004), 1089–1103.
- **Segal, *Categories and cohomology theories*** — G. Segal, Topology 13 (1974), 293–312.
- **McDuff–Segal** — D. McDuff and G. Segal, *Homology fibrations and the group-completion theorem*, Invent. Math. 31 (1976), 279–284.
- **Iwaniec 1987** — H. Iwaniec, *Fourier coefficients of modular forms of half-integral weight*, Invent. Math. 87 (1987), 385–401.
- **Conway–Sloane** — J. H. Conway and N. J. A. Sloane, *Sphere packings, lattices and groups*, 3rd edition, Grundlehren 290 (1999).

- **Hironaka 2011v3** — Yumiko Hironaka, *Spherical functions on U(2n)/(U(n)×U(n)) and hermitian Siegel series*. arXiv:0904.4304v3, 3 March 2011. https://arxiv.org/pdf/0904.4304v3
- **Cho–Yamauchi 2020v2** — Sungmun Cho and Takuya Yamauchi, *A reformulation of the Siegel series and intersection numbers*. arXiv:1805.01666v2, 18 April 2020. https://arxiv.org/pdf/1805.01666v2
- **Weil 1964** — André Weil, *Sur certains groupes d’opérateurs unitaires*. Acta Mathematica 111 (1964), 143–211. Published-layout academic copy. https://webhomes.maths.ed.ac.uk/~v1ranick/papers/weil2.pdf
- **Weil 1965** — André Weil, *Sur la formule de Siegel dans la théorie des groupes classiques*. Acta Mathematica 113 (1965), 1–87. https://doi.org/10.1007/BF02391774
- **Sansuc 1981** — Jean-Jacques Sansuc, *Groupe de Brauer et arithmétique des groupes algébriques linéaires sur un corps de nombres*. Journal für die reine und angewandte Mathematik 327 (1981), 12–80. https://doi.org/10.1515/crll.1981.327.12
- **Gross–Gan 1999** — Benedict H. Gross and Wee Teck Gan, *Haar measure and the Artin conductor*. Transactions of the American Mathematical Society 351 (1999), 1691–1704. https://doi.org/10.1090/S0002-9947-99-02095-4
- **Bruhat–Tits II** — François Bruhat and Jacques Tits, *Groupes réductifs sur un corps local. II. Schémas en groupes. Existence d’une donnée radicielle valuée*. Publications Mathématiques de l'IHÉS 60 (1984), 5–184. https://www.numdam.org/item/PMIHES_1984__60__5_0/
- **Kleinbock–Margulis 1998** — Dmitry Kleinbock and Grigory Margulis, *Flows on homogeneous spaces and Diophantine approximation on manifolds*. Annals of Mathematics 148 (1998), 339–360; arXiv:math/9810036. https://arxiv.org/pdf/math/9810036
- **Margulis–Tomanov 1994** — Grigory A. Margulis and George M. Tomanov, *Invariant measures for actions of unipotent groups over local fields on homogeneous spaces*. Inventiones Mathematicae 116 (1994), 347–392. https://doi.org/10.1007/BF01231565
- **Lindenstrauss 2001** — Elon Lindenstrauss, *Pointwise theorems for amenable groups*. Author manuscript dated 31 January 2001; published in Inventiones Mathematicae 146 (2001), 259–295. The layer's page locators refer to the author manuscript. https://doi.org/10.1007/s002220100162
- **Shah 1994** — Nimish A. Shah, *Unipotent flows on homogeneous spaces*. Ph.D. thesis, Tata Institute of Fundamental Research, 1994. https://people.math.osu.edu/shah.595/shah-phd.pdf
- **Dani–Margulis 1993** — S. G. Dani and G. A. Margulis, *Limit distributions of orbits of unipotent flows and values of quadratic forms*. Advances in Soviet Mathematics 16, Part I (1993), 91–137. This is the bounded-volume and general no-escape input named in Layer 4.
- **Mortenson 2016v2** — Eric T. Mortenson, *A double-sum Kronecker-type identity*. arXiv:1601.01913v2, 11 August 2016. https://arxiv.org/pdf/1601.01913v2
- **Mortenson 2017v2** — Eric T. Mortenson, *A Kronecker-type identity and the representations of a number as a sum of three squares*. arXiv:1702.01627v2, 13 February 2017. https://arxiv.org/pdf/1702.01627v2
- **O'Sullivan 2025v3** — Cormac O'Sullivan, *Topographs for binary quadratic forms and class numbers*. arXiv:2408.14405v3, 24 July 2025. https://arxiv.org/pdf/2408.14405v3
- **Siegel 1935** — Carl Ludwig Siegel, *Über die Classenzahl quadratischer Zahlkörper*. Acta Arithmetica 1 (1935), 83–86. [Publisher record](https://doi.org/10.4064/aa-1-1-83-86).
- **Banaszczyk 1993** — Wojciech Banaszczyk, *New bounds in some transference theorems in the geometry of numbers*. Mathematische Annalen 296 (1993), 625–635. https://doi.org/10.1007/BF01445125
- **Siegel 1945** — Carl Ludwig Siegel, *A mean value theorem in geometry of numbers*. Annals of Mathematics 46 (1945), 340–347. https://doi.org/10.2307/1969027
- **Hochman 2017** — Michael Hochman, *Notes on ergodic theory*, 5 July 2017, §3.3, Theorem 3.3.1 and proof, printed pp.18–19. https://math.huji.ac.il/~mhochman/courses/ergodic-theory-2017/notes.pdf
- **Lurie, Higher Topos Theory** — Jacob Lurie, author version dated April 2017, §5.3.5 and §5.4.2. https://www.math.ias.edu/~lurie/papers/HTT.pdf
- **Lurie, Higher Algebra** — Jacob Lurie, *Higher Algebra*, author version dated September 2017. https://www.math.ias.edu/~lurie/papers/HA.pdf
- **CDH I** — Baptiste Calmès, Emanuele Dotto, Yonatan Harpaz, Fabian Hebestreit, Markus Land, Kristian Moi, Denis Nardin, Thomas Nikolaus and Wolfgang Steimle, *Hermitian K-theory for stable infinity-categories I: Foundations*. arXiv:2009.07223v3, 27 December 2021. https://arxiv.org/pdf/2009.07223v3
- **CDH II** — The same nine authors, *Hermitian K-theory for stable infinity-categories II: Cobordism categories and additivity*. arXiv:2009.07224v5, 11 April 2025. https://arxiv.org/pdf/2009.07224v5
- **Hebestreit–Steimle 2025v5** — Fabian Hebestreit and Wolfgang Steimle, *Stable moduli spaces of hermitian forms*, with an appendix by Yonatan Harpaz. arXiv:2103.13911v5, 14 April 2025. https://arxiv.org/pdf/2103.13911v5
- **Hebestreit–Lachmann–Steimle 2023v2** — Fabian Hebestreit, Andrea Lachmann and Wolfgang Steimle, *The localisation theorem for the K-theory of stable infinity-categories*. arXiv:2205.06104v2, 14 March 2023. https://arxiv.org/pdf/2205.06104v2
- **Barwick, theorem of the heart** — Clark Barwick, *On exact infinity-categories and the Theorem of the Heart*. Author manuscript, §§1–6, pp.3–22; published in Compositio Mathematica 151 (2015), 2160–2186. https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/barwick-exact.pdf
- **Berrick–Karoubi–Schlichting–Østvær 2015v3** — A. J. Berrick, Max Karoubi, Marco Schlichting and Paul Arne Østvær, *The homotopy fixed point theorem and the Quillen–Lichtenbaum conjecture in hermitian K-theory*. arXiv:1011.4977v3, 18 February 2015. https://arxiv.org/pdf/1011.4977v3
- **Milne 2006** — James S. Milne, *Arithmetic Duality Theorems*, second edition, BookSurge, 2006. Author's freely available text. https://www.jmilne.org/math/Books/ADTnot.pdf
- **Quillen 1972** — Daniel Quillen, *On the cohomology and K-theory of the general linear groups over a finite field*. Annals of Mathematics 96 (1972), 552–586. https://doi.org/10.2307/1970825
- **Weibel, *The K-book*** — Charles A. Weibel, *The K-book: An introduction to algebraic K-theory*, Graduate Studies in Mathematics 145, American Mathematical Society, 2013. Locators refer to the author-hosted chapter files and their chapter page numbers. https://sites.math.rutgers.edu/~weibel/Kbook.html
- **Rognes–Weibel 2000** — John Rognes and Charles A. Weibel, *Two-primary algebraic K-theory of rings of integers in number fields*. Journal of the American Mathematical Society 13 (2000), 1–54. https://doi.org/10.1090/S0894-0347-99-00317-3
- **Friedlander 1976** — Eric M. Friedlander, *Computations of K-theories of finite fields*. Topology 15 (1976), 87–109.
- **Atiyah 1961** — M. F. Atiyah, *Characters and cohomology of finite groups*. Publications Mathématiques de l'IHÉS 9 (1961), 23–64. http://www.numdam.org/item/PMIHES_1961__9__23_0/
- **Platonov–Rapinchuk–Rapinchuk 2023** — Vladimir Platonov, Andrei Rapinchuk and Igor Rapinchuk, *Algebraic Groups and Number Theory*, Volume I, second edition, Cambridge University Press, 2023, Chapters 1–5. Locators in Layer 4 refer to this edition.
- **Kirschmer 2016** — Markus Kirschmer, *Definite quadratic and hermitian forms with small class number*. Habilitationsschrift, RWTH Aachen, 2016. http://www.math.rwth-aachen.de/~Markus.Kirschmer/papers/herm.pdf
- **Jacobowitz 1962** — R. Jacobowitz, *Hermitian forms over local fields*. Amer. J. Math. 84 (1962), 441–465.
- **Jacobson 1940** — N. Jacobson, *A note on hermitian forms*. Bull. Amer. Math. Soc. 46 (1940), 264–268.
- **Scharlau 1985** — W. Scharlau, *Quadratic and Hermitian Forms*. Grundlehren 270, Springer, 1985.
- **Knus 1991** — M.-A. Knus, *Quadratic and Hermitian Forms over Rings*. Grundlehren 294, Springer, 1991.
- **Witt 1937** — E. Witt, *Theorie der quadratischen Formen in beliebigen Körpern*. J. reine angew. Math. 176 (1937), 31–44.
- **O'Meara 1963** — O. T. O'Meara, *Introduction to Quadratic Forms*. Grundlehren 117, Springer, 1963.
- **Shimura 1964** — G. Shimura, *Arithmetic of unitary groups*. Ann. of Math. 79 (1964), 369–409.
- **Harris–Kudla–Sweet 1996** — M. Harris, S. S. Kudla and W. J. Sweet, *Theta dichotomy for unitary groups*. J. Amer. Math. Soc. 9 (1996), 941–1004.
- **Landherr 1936** — W. Landherr, *Äquivalenz Hermitescher Formen über einem beliebigen algebraischen Zahlkörper*. Abh. Math. Sem. Univ. Hamburg 11 (1936), 245–248.
- **Stacks Project, §10.121** — The Stacks Project, *Commutative Algebra*, §10.121 *Orders of vanishing*. https://stacks.math.columbia.edu/tag/02MB
- **Kneser 1957** — M. Kneser, *Klassenzahlen definiter quadratischer Formen*. Arch. Math. 8 (1957), 241–250.
- **Hoffmann 1991** — D. W. Hoffmann, *On positive definite hermitian forms*. Manuscripta Math. 71 (1991), 399–429.
- **Schiemann 1998** — A. Schiemann, *Classification of Hermitian forms with the neighbour method*. J. Symbolic Comput. 26 (1998), 487–508.
- **Gan–Yu 2000** — W. T. Gan and J.-K. Yu, *Group schemes and local densities*. Duke Math. J. 105 (2000), 497–524.
- **Hironaka 1998** — Y. Hironaka, *Local zeta functions on Hermitian forms and its application to local densities*. J. Number Theory 71 (1998), 40–64.
- **Braun 1941** — H. Braun, *Zur Theorie der hermitischen Formen*. Abh. Math. Sem. Hansischen Univ. 14 (1941), 61–150.
- **Kudla 1997** — S. S. Kudla, *Central derivatives of Eisenstein series and height pairings*. Ann. of Math. 146 (1997), 545–646.
- **Pila–Tsimerman [PT]** — Jonathan Pila and Jacob Tsimerman, *The André–Oort conjecture for the moduli space of Abelian surfaces*. arXiv:1106.4023v1, preprint pagination; Compositio 149 (2013), 204–216, edition identified but not collated. https://arxiv.org/pdf/1106.4023v1

## Misprints in the sources

The following passages of the sources are misprinted or incomplete as printed; the targets above use the corrected statements. Each item gives the passage and the correction.

- **E1** (Couveignes2020, §3, published p.493 (PDF p.7).) Use `𝓛 ⊗_Z R`, equivalently rationalize over Z first and then extend from Q to R.
- **E2** (Horesh–Karasik 2023, published p.1290 (physical PDF p.38), paragraph immediately after the proof of Proposition B.3; the preprint p.34 (physical p.34) has the stronger finite-group claim.) For nonsaturated Λ only Δ/Λ has nonzero torsion. Its map to π(Δ) has kernel `(Δ∩span_R Λ)/Λ`; π(Δ), being a subgroup of a real vector space, is torsion-free. B.3 itself remains valid under primitivity.
- **E3** (Horesh–Karasik 2023, published p.1290, Proposition B.4 proof, three transitions from squared Gram determinants to signed block determinants.) Use absolute values on all three determinants, or explicitly select compatible positively oriented bases/coordinates before these steps. The covolume quotient theorem is unchanged.
- **E4** (Horesh–Karasik, arXiv v2, p.28, Example A.5; compare published p.1285, Example A.4.) The numerator is adj(BᵀB). The published displayed formula corrects it; its following prose still calls the adjugate that of B and should also say BᵀB.
- **E5** (Horesh–Karasik, arXiv v2, p.34, Proposition B.5 proof, final paragraph and preceding span label; compare published p.1291.) Use the last complementary columns C of B: π(B) as an image lattice is spanned by π(C), not π(B′). The preceding common-span label must be VΛ-perp rather than VΛ. The published text replaces the proof with the correct direct pairing argument.
- **E6** (Horesh–Karasik, arXiv v2, p.29, Proposition A.6 proof; compare published pp.1285–1286, Lemma A.5 and Proposition A.6.) Specify the quotient Haar measure and show the duality is induced by the identity on SO(n) and the inverse-transpose Cartan automorphism on GL(d). The published text supplies that argument; no measure-space claim is used in this roadmap.
- **E7** (Horesh–Karasik 2023, published p.1261, Definition 2.2, orientation on an arbitrary full lattice in VΛ-perp.) For arbitrary full L the criterion is det(B|C)>0. Equality to one is valid only with the additional normalization covol(Λ)covol(L)=1, which is imposed on the subsequently defined space of pairs but not on the stated arbitrary L.
- **E10** (Voight, *Quaternion algebras*, §9.4.5: publisher version of record (2021), printed p.144 / physical p.160; post-publication v1.0.7u (5 August 2026), printed p.140 / physical p.160.) Every finitely generated torsion-free module over a DVR is free. The lattice applications have that torsion-free hypothesis because their carriers are submodules of a fraction-field vector space.
- **E12** (Voight, *Quaternion algebras*, Example 9.8.2, post-publication v1.0.7u (5 August 2026), printed p.147 / physical p.167, final uniqueness assertion.) The stated normalization of a does not give a unique coefficient triple [a,1,c] within an integral isometry class. Retain existence of an atomic presentation, and require a separate justified classification/normalization for uniqueness.
- **E13** (Schlichting, *Hermitian K-theory of exact categories*, Example 2.2, printed p.109 / physical PDF p.5.) Read P(R) as finitely generated projective right R-modules. The following bidual isomorphism and split exact category with duality assertion use that restriction.
- **E14** (Morris, arXiv math/0106063v6, prose immediately before Theorem 20.3.3, printed p.413 / physical p.429.) Insert unipotent in the preceding orbit-closure summary, as in the immediately following Theorem 20.3.3.
- **E15** (Voight, *Identifying the matrix ring*, arXiv v2, Example 3.14, printed p.13.) Both correction terms have a minus sign.
- **E16** (Weibel, *The K-book*, author-hosted Chapter VI, Theorem 10.1(5)–(6), p.60.) With `c_j` the positive numerator of `|B_(2j)/(4j)|` in lowest terms, read `|K_(8k+6)(Z)|=c_(2k+2)` and `K_(8k+7)(Z)≅Z/w_(4k+4)`, as in Table 10.1.1 on the same page and in the proof, which gives `|K_(4m−2)(Z)|=c_m`; the integer-table motivation uses these values.
- **E17** (SchlichtingDerived, arXiv:1209.0848v3, Example 1.30, printed p.21, component formula.) For a component `f:X^i→Y^j`, use `DY^(−j)→DX^(−i)` with sign `(−1)^(j(j−i))`. This follows from §1.11, p.22: a functional on `Y^j` has degree `−j`. The printed exponent `i(j−i)` with these component indices fails the Hom differential identity; the two-term complex in §6.8a gives `+id` on one side and `−id` on the other. The dual differential and bidual signs are unchanged.
