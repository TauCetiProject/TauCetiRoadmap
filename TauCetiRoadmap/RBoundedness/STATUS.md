<!--tauceti-status:v1 {"roadmap":"RBoundedness","to_sha":"017645e1e702a05c75900a92601120c608b8fde3","ts":"2026-12-26T21:52:07Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","remaining":"diagonal_lift: the α⁺α⁻ bound for all length-n diagonals (§1.2)","state":"partial"},{"id":"Layer 2","remaining":"Hilbert corollary and translations (§2.1); Gaussian upper bound, γ-versus-R comparison and converse (§2.2); lattice comparisons and PowerTest (§2.3)","state":"partial"},{"id":"Layer 3","remaining":"duality and interpolation (§3.1); §3.2; positive domination, tensor extensions, phase conditional expectations, ball averages (§3.3)","state":"partial"},{"id":"Layer 4","remaining":"weighted extrapolation and radial_family; weight-selection equivalences built on the minimax theorem","state":"partial"},{"id":"Layer 5","remaining":"W¹,¹ orbit representation (§5.1); §§5.2–5.4","state":"partial"},{"id":"Layer 6","state":"untouched"},{"id":"Layer 7","state":"untouched"}],"readme_sha":"43e55a03cfd334ffe7634a5011e8d6b4f05f66117b4af4a85eabfd5e52abd1c0","roadmap":"RBoundedness","to_sha":"017645e1e702a05c75900a92601120c608b8fde3"}-->
# Status: RBoundedness

This file documents the status of the RBoundedness roadmap up until `017645e` (2026-12-26T21:52:07Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Layer 1 is done except for the α⁺α⁻ diagonal lift. Layer 2 has its rank-one and Gaussian-ball tests, the coordinate-functional computations and the scalar square-function comparison, but not the Hilbert-space corollary, translations, the γ-versus-R comparison or lattice square functions. Layers 3, 4 and 5 are partial and their main theorems are still ahead. Layers 6 and 7 have not begun.

### Named results

- **Uniform bounds versus type and cotype**: every uniformly bounded family between nonzero spaces has finite R-bound at moment two exactly when the source has cotype two and the target has type two. Rank-one families realise both constants exactly ([`forall_familyBound_two_lt_top_iff`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/TypeCotype.html#TauCeti.RBounded.forall_familyBound_two_lt_top_iff), with the upper bound [`familyBound_le_tau_mul_cot`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/TypeCotype.html#TauCeti.RBounded.familyBound_le_tau_mul_cot)).
- **The Gaussian bound of the operator ball**: for standard Gaussian coefficients, the closed unit ball of X → Y has family bound exactly the type-two constant of Y times the cotype-two constant of X, and so does the rank-one ball ([`familyBound_closedBall`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/GaussianBall.html#TauCeti.RBounded.familyBound_closedBall)).
- **R-bounds as diagonal norms**: the family bound is the supremum of the norms of the finite diagonal maps on the coordinate model, with repetitions allowed. The same identity holds in any linearly isometric model of the tuple spaces ([`familyBound_eq_iSup_eNorm_finiteDiagonal`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/FiniteDiagonal.html#TauCeti.RBounded.familyBound_eq_iSup_eNorm_finiteDiagonal)).
- **Square functions versus random tests**: for Hilbert-valued families from Lᵖ to L^q, the optimal square-function constant equals the R-bound at exponent two. Elsewhere the two agree up to moment-comparison factors, so square boundedness is equivalent to the real-sign test and to the phase test ([`squareFunctionBound_eq_familyBound_two`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/SquareFunction.html#TauCeti.RBounded.squareFunctionBound_eq_familyBound_two), [`squareFunctionBound_lt_top_iff_familyBound_rademacherMeasure_lt_top`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/SquareFunction.html#TauCeti.RBounded.squareFunctionBound_lt_top_iff_familyBound_rademacherMeasure_lt_top)).
- **R-boundedness of conditional expectations**: for real signs, the conditional expectations of a linearly ordered σ-finite filtration have bound at most the optimal randomized upper martingale constant ([`familyBound_rademacherMeasure_range_relativeCondExpLpCLM_le_betaRandom`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/ConditionalExpectation.html#TauCeti.RBounded.familyBound_rademacherMeasure_range_relativeCondExpLpCLM_le_betaRandom)).

### Notable definitions and infrastructure

- **The family bound** ([`familyBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/Basic.html#TauCeti.RBounded.familyBound)) is the supremum of finite test ratios for any coefficient law and any pair of moments. One definition therefore covers R-, γ- and phase bounds, and the phase case is the existing `RadBound`.
- **Integral means** ([`integralMeans`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/Integral.html#TauCeti.RBounded.integralMeans)) are the operators given vectorwise by integrating an operator field against weights in a unit ball of Lᵃ. This is the family Layer 5 studies. Its L¹ case [keeps the bound of the family the field lies in](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/Integral.html#TauCeti.RBounded.familyBound_integralMeans_one_le).
- **Kneser's minimax theorem** ([`Kneser.exists_iSup₂_eq_iSup₂_iInf₂`](https://taucetiproject.org/docs/TauCeti/Analysis/Convex/Minimax.html#TauCeti.Kneser.exists_iSup₂_eq_iSup₂_iInf₂)) holds for functions valued in (−∞, ∞], which is the form weight selection in §4.2 needs.

### Roadmap coverage

- **Layer 1** is partial. §§1.1 and 1.3 are done, and §1.2 now has the reduction to distinct operators and the identification with finite diagonal norms. Only `diagonal_lift` remains.
- **Layer 2** is partial.
  - §2.1 lacks the Hilbert-space corollary for X = Y and the translations.
  - §2.2 has the weighted coordinate functionals on ℓ∞ⁿ and c₀ and the Gaussian lower bound √(n/(4 log 2n)). It lacks the upper bound √(10n/log n), the γ-versus-R comparison and its converse.
  - §2.3 has the abstract [`squareBound`](https://taucetiproject.org/docs/TauCeti/Analysis/Normed/Operator/RBounded/SquareFunction.html#TauCeti.RBounded.squareBound) and the scalar Lᵖ-to-L^q comparison. It lacks the lattice comparisons and `PowerTest`.
- **Layer 3** is partial. §3.3 has pointwise multipliers and the real-sign conditional expectations. §3.1, §3.2, positive domination, Hilbert tensor extensions, phase-law conditional expectations and ball averages are absent.
- **Layer 4** is partial: only the minimax theorem and radial-envelope domination are in.
- **Layer 5** is partial. §5.1 has its L¹ endpoint, the integrable-orbit bound through the orbit map and the norm-majorant bound. It lacks the W¹,¹ representation, and §§5.2–5.4 are untouched.
- **Layers 6 and 7** are untouched here.

## The frontier

- **Diagonal lift (§1.2).** The diagonal-norm identification is now in. What remains is the bound α⁺(p,X)α⁻(p,Y)Rₚ(S) for all length-n diagonals, which uses the array comparisons of TypeCotype §7.1. §3.2 and §6.3 depend on it.
- **Lattice square functions (§2.3).** `real_lattice_bounds`, `complex_lattice_bounds` and `PowerTest` remain. Both `radial_family` (§4.1) and the weight-selection equivalences (§4.2) need them.
- **γ versus R (§2.2).** Three things remain: the upper estimate √(10n/log n) for unweighted Gaussian coordinates, the comparison under finite Gaussian cotype, and the converse showing that this comparison forces finite cotype. The converse can use the union rules of §1.3, which are already in place.
- **Rest of §2.1.** The Hilbert-space characterisation for X = Y and the translations on Lᵖ(ℝ;X) remain. The first needs the Hilbertian-distortion input of TypeCotype §3.2, which the tree index does not show under the names searched.
- **Rest of Layer 3 and §5.1.** Several pieces remain:
  - the duality bound with the K-convexity constant;
  - positive domination and tensor extensions;
  - the phase and ball-average versions of the conditional expectation estimate;
  - the W¹,¹ orbit representation that completes §5.1.
