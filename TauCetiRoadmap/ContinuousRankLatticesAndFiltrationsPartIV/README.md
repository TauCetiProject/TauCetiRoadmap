# Roadmap: continuous rank lattices and their filtrations, part IV

**Summary.** The result this roadmap serves is the abc conjecture over ℚ with an explicit constant, which the Lean development of Alpöge et al. in the edition LSABC26 derives from an outline whose steps include a Gaussian model and a Witt vanishing theorem; the steps between those two compute with the filtrations of a module with a real rank as with square-integrable random variables (Downstream consumers, below). This roadmap develops that calculus: the analysis of the square-integrable (L²) filtrations of a continuous rank lattice L, the decreasing families (x_a)_(a∈ℝ) in L that are left-continuous, x_a = ⨅_(b<a) x_b, run from ⊤ to ⊥, and satisfy a second-moment condition on a ↦ val(x_a). In the measure algebra of a probability space they are the level sets {X ≥ a} of square-integrable random variables. Throughout, L carries its complete-lattice structure, 𝔉(L) is the set of its L² filtrations, ordered levelwise and met and joined levelwise, and d, m, M, x ∗ y and ID_deg are the distance, the first and mixed moments, the sup-convolution and the integrated degrees of ContinuousRankLatticesAndFiltrations.

The headline theorems:

- *Convolution is a meet of joins.* For x, y ∈ 𝔉(L) and every real c, (x ∗ y)_c = ⨅_(a∈ℝ) (x_a ⊔ y_(c−a)). So x ∗ y is the greatest family z with z_(a+b) ≤ x_a ⊔ y_b for all a, b, and the least left-continuous family with x_a ⊓ y_b ≤ z_(a+b) for all a, b. For every z ∈ 𝔉(L) the square defect M(x, x) + M(y, y) + M(z, z) + 2M(x, y) − 2M(z, x) − 2M(z, y) is the integral over the plane of the triangle defect rd(x_a, z_(a+b)) + rd(z_(a+b), y_b) − rd(x_a, y_b), so it is nonnegative, and the triangle defect vanishes identically at z = x ∗ y.
- *The sorting inequality of exponent 2.* In every shift lattice the L² points satisfy d(F ⊓ G, F′ ⊓ G′)² + d(F ⊔ G, F′ ⊔ G′)² ≤ d(F, F′)² + d(G, G′)². Hence so does 𝔉(L), and d(x ⊓ y, x)² + d(x, x ⊔ y)² = d(x, y)² for all x, y ∈ 𝔉(L).
- *Convergence.* An increasing sequence of L² points of a shift lattice at bounded distance from the base point has a least upper bound, which is an L² point and the limit of the sequence. If w_i, x ∈ 𝔉(L) and, at almost every level a, the (w_i)_a lie between u_a and v_a for two fixed u, v ∈ 𝔉(L) and converge to x_a, then d(w_i, x) → 0.
- *The Lovász extension.* On the subsets of a finite set α, ranked by a positive weight, the L² filtrations are exactly the families a ↦ {i : a ≤ X_i} for X : α → ℝ, and for every function χ on the subsets the integrated degree of χ − χ(∅) at this family is the Lovász extension of χ at X.

Three roadmaps place it. ContinuousRankLatticesAndFiltrations supplies the lattices, the filtrations and their distance, moments, convolution and integrated degrees; ContinuousRankLatticesAndFiltrationsPartIII the sorting inequality in a lattice with a pseudometric and the rules of relative rank; MatroidOptimization the Lovász extension of a set function. Shift lattices, their L² points and the identification of 𝔉(L) with the L² points of one of them are set up here, in 2.2 and 2.3.

Below, Layer 1 treats decreasing families of L: one-sided limits, measurability, tails, integrable differences and the distance as an integral over the plane. Layer 2 treats the sorting inequality of exponent 2, in general, for shift lattices, which it defines together with their L² points and distance, and for filtrations; Layer 3 dominated and monotone convergence; Layer 4 the square defect and, from it, the meet-of-joins formula with its extremal properties; Layer 5 integrated degrees of arbitrary functions and the Lovász extension.

## Conventions

- **Lattices.** L is a continuous rank lattice (ContinuousRankLatticesAndFiltrations §1.1) with the complete-lattice structure of ContinuousRankLatticesAndFiltrations §1.3(d), whose order, ⊔, ⊓, ⊥ and ⊤ are the given ones. rel(a, b) = val(a) − val(a ⊓ b) is the relative rank and rd(a, b) = val(a ⊔ b) − val(a ⊓ b) the rank distance, a metric on L; limits in L are taken for rd. "Increasing" and "decreasing" are weak.
- **Filtrations.** 𝔉(L) is the set of L² filtrations of ContinuousRankLatticesAndFiltrations §3.1, with its conditions (1)–(6). The order on 𝔉(L) is levelwise, x ≤ y when x_a ≤ y_a for every a, and (x ⊓ y)_a = x_a ⊓ y_a, (x ⊔ y)_a = x_a ⊔ y_a; these are again L² filtrations (2.3(e)). From ContinuousRankLatticesAndFiltrations come const_c, the one-step filtration 1_S, shift_c(x)_a = x_(a−c), finite-step filtrations (ContinuousRankLatticesAndFiltrations §3.2), the dilation t·x with (t·x)_a = x_(a/t) for t > 0 and 0·x = const_0, the truncation x^A at A ≥ 0, which is ⊤ for a ≤ −A, x_a for −A < a ≤ A and ⊥ for a > A (ContinuousRankLatticesAndFiltrations §3.3), the rank measure μ_x and joint rank measure ν_(x,y) (ContinuousRankLatticesAndFiltrations §4.2), the moments m(x) = ∫ s dμ_x and M(x, y) = ∫ st dν_(x,y) (ContinuousRankLatticesAndFiltrations §4.3), the distance d (ContinuousRankLatticesAndFiltrations §5.1), ‖x‖ = d(x, const_0), the convolution x ∗ y (ContinuousRankLatticesAndFiltrations §7.1) and the integrated degree ID_deg (ContinuousRankLatticesAndFiltrations Layer 8). Witness for the direction of shifts: m(shift_c x) = m(x) + c·val(⊤) (ContinuousRankLatticesAndFiltrations §7.2(b)).
- **Tails.** For s : ℝ → L, the tail is τ_s(a) = val(⊤) − val(s_a) for a ≤ 0 and τ_s(a) = val(s_a) for a > 0; it is rd(s_a, (const_0)_a). Witness: τ_(1_S) is 0 on (−∞, 0], val(S) on (0, 1] and 0 after, and 2∫ abs(a)·τ_(1_S)(a) da = val(S) = ‖1_S‖².
- **Level gaps.** For x, y ∈ 𝔉(L), G_(x,y)(a, b) = rel(x_a, y_b) for b < a and G_(x,y)(a, b) = rel(y_b, x_a) for a ≤ b. Witness of the orientation: for x = const_1 and y = const_0, G_(x,y) is val(⊤) on the triangle 0 < b < a ≤ 1 and 0 elsewhere (1.4, Checks).
- **Square defect.** For x, y, z ∈ 𝔉(L), Q(x, y; z) = M(x, x) + M(y, y) + M(z, z) + 2M(x, y) − 2M(z, x) − 2M(z, y), the formal expansion of the square of x + y − z, and T_(x,y,z)(a, b) = rd(x_a, z_(a+b)) + rd(z_(a+b), y_b) − rd(x_a, y_b) is its triangle defect.
- **Shift lattices.** A shift lattice (2.2(a)) is a real-valued lattice with a real rank, a flow of order automorphisms shift_s with val(shift_s a) = val(a) + s·rank, and a base point o with val(o) = 0 and o ≤ shift_s(o) for every s ≥ 0. Its L² points, the shifted relative ranks ρ_FG(r) = rel(F, shift_r G) and the distance d of L² points are defined in 2.2(b), (c) and (e).
- **Sorting inequality.** A lattice with a pseudometric d satisfies the sorting inequality of exponent p if d(x ⊓ y, x′ ⊓ y′)^p + d(x ⊔ y, x′ ⊔ y′)^p ≤ d(x, x′)^p + d(y, y′)^p for all x, x′, y, y′ (ContinuousRankLatticesAndFiltrationsPartIII, Conventions). Here p = 2.
- **Integrals.** Integrals on ℝ and ℝ² are against Lebesgue measure. ID_deg(z) = ∫_(a>0) deg(z_a) da + ∫_(a≤0) (deg(z_a) − deg(⊤)) da *converges* when both integrals converge; the statements of Layer 5 carry this as a hypothesis wherever it is not automatic.
- **Convolution.** x ∗ y is commutative (ContinuousRankLatticesAndFiltrations §7.2(a)). No statement here uses associativity, which ContinuousRankLatticesAndFiltrations does not claim and which fails in general: for a modular lattice of finite length the sum of two ℝ-filtrations, which is their convolution, is not associative (Cor18, 2.2.9).
- **Formal statements.** The headline theorems are stated against the pinned Mathlib and Tau Ceti in the companion Lean file, in the namespace of this roadmap, and each declaration is named at its section below. The file follows the formal conventions of ContinuousRankLatticesAndFiltrations.
  - L carries its complete-lattice structure, and filtrations are functions ℝ → L satisfying the predicate of L² filtrations. Levelwise order, meets and joins are Mathlib's pointwise structure on functions ℝ → L.
  - The definitions that the statements use are restated with identical bodies, since the Lean file imports no roadmap: from ContinuousRankLatticesAndFiltrations, real-valued and continuous rank lattices (`IsRealValuedLattice`, `IsContinuousRankLattice`), rd and rel (`rankDist`, `relRank`), L² filtrations (`IsSquareIntegrableFiltration`), the distance d (`filtrationDist`, the formula of ContinuousRankLatticesAndFiltrations §5.1), the convolution (`supConv`) and the integrated degree (`degreeIntegral`); from MatroidOptimization, the Lovász extension (`lovaszExtension`), a function of set functions on the finite subsets of α, which the pinned Tau Ceti does not have. const_c of ContinuousRankLatticesAndFiltrations §3.2 is the function `constFiltration`, equal to ⊤ at a ≤ c and to ⊥ at a > c. Shift lattices (`IsShiftLattice`), L² points (`IsSquareIntegrablePoint`) and their distance (`shiftDist`) are this roadmap's definitions 2.2(a), (b) and (e).
  - Distances are these formulas evaluated at L² filtrations and at L² points, and ‖x‖ is the distance to const_0. Convergence in L (3.1) is for a metric on L whose distance is rd, which exists by ContinuousRankLatticesAndFiltrations §1.2(b).
  - In 5.3 the subsets of α are the sets of elements of α, with val(A) the sum of the w_i over i ∈ A, and a function χ on them is passed to the Lovász extension through the identification of finite subsets with sets.
  - The stated sections are 2.2 (the definitions of (a), (b) and (e), and the inequality), 2.3 (the inequality), 3.1, 3.2 (increasing sequences), 3.3 (increasing sequences), 4.1(a) with Q written as in (b), 4.2, and 5.3(a) (the bijection) and (b). The others are the measure theory of decreasing families, the properties of shift lattices and L² points in 2.2(a)–(f), the shift lattice of families of 2.3(d), (e), the general consequences of the sorting inequality, among them Pythagoras for filtrations in 2.3(b), which follows from the inequality of 2.3 in a few lines by the route of 2.1(b), the extremal properties of 4.3(b), which follow in a few lines from the formula of 4.2 and the definition of convolution, the rules of the calculus of integrated degrees and the API these theorems rest on; these are stated in this README only, with their Checks.
- **Sources.** LSABC26 locates the statements, by file under its folder src/Lib/ValuedLattice/RealFiltration at commit 6b1a33c and by declaration. Its names for the step integral, the sum of filtrations and the triangle defect are not used: its step integral of χ is the integrated degree of χ − χ(⊥), and its sum is the convolution x ∗ y. Cor18 is a classical comparison for lattices of finite length. The statements here are self-contained.

## Layer 1: Decreasing families and their tails

### 1.1 Decreasing families

Let s : ℝ → L be decreasing.

- (a) *One-sided limits.* As b increases to a, s_b → ⨅_(b<a) s_b; as b decreases to a, s_b → ⨆_(b>a) s_b.
- (b) s_b → s_a as b increases to a exactly when s_a = ⨅_(b<a) s_b. So condition (2) of ContinuousRankLatticesAndFiltrations §3.1 is left-continuity for rd.
- (c) s is continuous at a exactly when a ↦ val(s_a) is. Hence s is continuous outside a countable set, and it is strongly measurable.
- (d) Suppose also s_a = ⨅_(b<a) s_b for every a, and let K ⊆ L be closed. If s_a ∈ K for almost every a, then s_a ∈ K for every a.

Route:

- (a) L with rd is a metric lattice whose metric is complete (ContinuousRankLatticesAndFiltrations §1.3(c)). Indexed by b < a, increasing to a, the s_b form a decreasing net with val at least 0; indexed by b > a, decreasing to a, they form an increasing net with val at most val(⊤). So the first converges to the greatest lower bound g = ⨅_(b<a) s_b of its terms and the second to their least upper bound ⨆_(b>a) s_b (ContinuousRankLatticesAndFiltrationsPartIII §4.2(a)).
- (b) Limits are unique, s_a ≤ g, and comparable elements with equal val coincide, as val is strictly increasing (ContinuousRankLatticesAndFiltrations §1.1).
- (c) Any two values of s are comparable, so s_b → s_a exactly when val(s_b) → val(s_a) (ContinuousRankLatticesAndFiltrationsPartIII §2.2(g)). A monotone real function is continuous outside a countable set (Mathlib `Antitone.countable_not_continuousAt`), and a function on ℝ continuous outside a countable set is strongly measurable (Mathlib `MeasureTheory.StronglyMeasurable.of_countable_not_continuousAt`).
- (d) The set of b with s_b ∈ K has full measure, so it is dense (Mathlib `MeasureTheory.Measure.dense_of_ae`) and contains b_n increasing to a. Then s_(b_n) → s_a by (b), and K is closed.

*Needs:* ContinuousRankLatticesAndFiltrations §§1.1, 1.2, 1.3 and 3.1; ContinuousRankLatticesAndFiltrationsPartIII §§2.2 and 4.2; Mathlib `Antitone.countable_not_continuousAt`, `MeasureTheory.StronglyMeasurable.of_countable_not_continuousAt`, `MeasureTheory.Measure.dense_of_ae`.

**Checks.**

- *Left-continuity is needed in (d).* In the chain [0, 1] with val the identity, let s_a = 1 for a < 0, s_0 = 1/2 and s_a = 0 for a > 0. It is decreasing, and s_a lies in the closed set {0, 1} for every a ≠ 0, but not at a = 0. Here ⨅_(b<0) s_b = 1 ≠ s_0, so s is not left-continuous at 0.
- *Jumps.* In the measure algebra of a probability space (ContinuousRankLatticesAndFiltrations §1.4(b)), let s_a = [X ≥ a]. The two limits of (a) at a are [X ≥ a] and [X > a], at rank distance P(X = a). So s jumps exactly at the atoms of the law of X, which are countably many, as (c) says.

(LSABC26, RealFiltration/Basic.lean: Antitone.tendsto_iff_val, Antitone.tendsto_nhdsLT_iInf, Antitone.continuousWithinAt_Iio_of_iInf_le, Antitone.countable_not_continuousAt_of_val, Antitone.stronglyMeasurable_of_val, RealFiltration.tendsto_step_nhdsGT and RealFiltration.step_mem_of_ae.)

### 1.2 Tails and the second-moment condition

- (a) Let s : ℝ → L be decreasing. Then a ↦ abs(a)·τ_s(a) is integrable on ℝ exactly when conditions (5) and (6) of ContinuousRankLatticesAndFiltrations §3.1 hold, and then ⨆_a s_a = ⊤ and ⨅_a s_a = ⊥, which are conditions (3) and (4). With 1.1(b): 𝔉(L) is the set of decreasing s : ℝ → L that are left-continuous for rd and have abs(a)·τ_s(a) integrable on ℝ.
- (b) *Integrability criteria.* Let s be decreasing.
  - If w : ℝ → ℝ is continuous, g is integrable on ℝ, R is real and abs(w(a))·τ_s(a) ≤ g(a) whenever abs(a) > R, then abs(w)·τ_s is integrable.
  - If x, y ∈ 𝔉(L) and x_a ⊓ y_a ≤ s_a ≤ x_a ⊔ y_a for almost every a, then τ_s ≤ τ_x + τ_y almost everywhere, and abs(a)·τ_s(a) is integrable.
  - If τ_s(a) ≤ e^(C − abs(a)) for every a and some real C, then abs(a)·τ_s(a) is integrable.
- (c) For x ∈ 𝔉(L), τ_x is integrable on ℝ.

In this notation ContinuousRankLatticesAndFiltrations §5.1(c) reads ‖x‖² = 2∫ abs(a)·τ_x(a) da.

Route:

- (a) On (0, ∞), abs(a)·τ_s(a) = a·val(s_a), and on (−∞, 0) it is the absolute value of a·(val(⊤) − val(s_a)); the point 0 is null. If val(s_a) ≥ ε > 0 for every a, then a·val(s_a) ≥ εa on (0, ∞), which is not integrable. So the infimum of val(s_a) is 0, and the meet of the chain (s_a) has val 0 (ContinuousRankLatticesAndFiltrations §1.3(b)); it is ⊥, as val is strictly increasing with val(⊥) = 0 (ContinuousRankLatticesAndFiltrations §1.1). The join is dual.
- (b) a ↦ val(s_a) is monotone, hence measurable (Mathlib `Antitone.measurable`), and 0 ≤ τ_s ≤ val(⊤). So abs(w)·τ_s is bounded on [−R, R] and dominated by g outside (Mathlib `MeasureTheory.Integrable.mono'`). For the squeeze: for a > 0, val(s_a) ≤ val(x_a ⊔ y_a) ≤ val(x_a) + val(y_a) (ContinuousRankLatticesAndFiltrationsPartIII §2.3(b)); for a ≤ 0, val(⊤) − val(s_a) ≤ val(⊤) − val(x_a ⊓ y_a) ≤ (val(⊤) − val(x_a)) + (val(⊤) − val(y_a)) by modularity. So the measurable function abs(a)·τ_s(a) is at most abs(a)·(τ_x(a) + τ_y(a)) for almost every a, and the latter is integrable by (a) for x and y; hence abs(a)·τ_s(a) is integrable (Mathlib `MeasureTheory.Integrable.mono'`). For exponential tails apply the first criterion with w(a) = a, g(a) = abs(a)·e^(C − abs(a)) and R = 0.
- (c) τ_x ≤ val(⊤) on [−1, 1], and τ_x(a) ≤ abs(a)·τ_x(a) outside.

*Needs:* 1.1; ContinuousRankLatticesAndFiltrations §§1.1, 1.3 and 3.1; ContinuousRankLatticesAndFiltrationsPartIII §2.3; Mathlib `Antitone.measurable`, `MeasureTheory.Integrable.mono'`.

**Checks.**

- *Two elements.* Let L = {⊥ < ⊤} with val(⊤) = v > 0. The L² filtrations are the const_c, with ∫ abs(a)·τ(a) da = v·c²/2; for c = 2 this is 2v, and 2·2v = 4v = ‖const_2‖². The constant families ⊤ and ⊥ are decreasing and left-continuous, but their tails equal v on a half-line, so they are not L² filtrations.
- *Weighted subsets.* In the subsets of α = {1, 2, 3} with val(A) = Σ_(i∈A) w_i and w = (1, 2, 3), the family a ↦ {i : a ≤ X_i} with X = (3/2, −2, 1/2) has 2∫ abs(a)·τ(a) da = 1·9/4 + 2·4 + 3·1/4 = 11 = Σ_i w_i·X_i².
- *The upper bound is needed in the squeeze.* In the two-element lattice, the constant family ⊤ lies above const_0 ⊓ const_0 = const_0, but its tail is v on (0, ∞).

(LSABC26, RealFiltration/Basic.lean: MetricLattice.tail, MetricLattice.tail_eq, Antitone.integrable_mul_tail, the structure RealFiltration, Antitone.integrable_mul_of_mem_uIcc and RealFiltration.integrable_tail; RealFiltration/Metric.lean: Real.integral_posPart_mul_exp and Antitone.integrable_mul_of_tails_le_exp.)

### 1.3 Integrable differences and a Markov inequality

Let x, y ∈ 𝔉(L).

- (a) If χ : L → ℝ is K-Lipschitz for rd, then a ↦ χ(x_a) − χ(y_a) is integrable, and ∫ abs(χ(x_a) − χ(y_a)) da ≤ K·∫ rd(x_a, y_a) da ≤ K·val(⊤)^(1/2)·d(x, y).
- (b) *Markov inequality.* For b ≤ a, rel(x_a, y_b)·(a − b) ≤ ∫ rel(x_c, y_c) dc. The right side is I(x, y, 0) of ContinuousRankLatticesAndFiltrations §5.1.

Route:

- (a) abs(χ(x_a) − χ(y_a)) ≤ K·rd(x_a, y_a) ≤ K·(τ_x(a) + τ_y(a)), by the triangle inequality through (const_0)_a; the right side is integrable by 1.2(c). The integrand is measurable, as χ is continuous and x, y are strongly measurable (1.1(c)). The last bound is ContinuousRankLatticesAndFiltrations §5.2.
- (b) For c ∈ [b, a], x_a ≤ x_c and y_c ≤ y_b, so rel(x_a, y_b) ≤ rel(x_c, y_c), as rel increases in its first argument and decreases in its second (ContinuousRankLatticesAndFiltrationsPartIII §2.1(e)). Integrate over [b, a]. The integrand c ↦ rel(x_c, y_c) is nonnegative, measurable as in (a), since rel is continuous (ContinuousRankLatticesAndFiltrations §1.2(a)), and at most rd(x_c, y_c) ≤ τ_x(c) + τ_y(c), which is integrable by 1.2(c), as in the route of (a).

*Needs:* 1.1, 1.2; ContinuousRankLatticesAndFiltrations §§1.2, 5.1 and 5.2; ContinuousRankLatticesAndFiltrationsPartIII §2.1; Mathlib `LipschitzWith`.

**Checks.**

- *Markov is sharp.* In L = {⊥ < ⊤} with val(⊤) = v, take x = const_1 and y = const_0. For 0 < b < a = 1, rel(x_1, y_b) = v, so the left side is v·(1 − b), which tends to v as b → 0. The right side is v, the integral of v over (0, 1]. At b = 0 the left side is 0, as y_0 = ⊤.
- *Lipschitz functions are needed.* On the chain [0, 1] with val the identity, x_a = 1 for a ≤ 1 and x_a = a^(−5/2) for a > 1 is an L² filtration, as ∫_1^∞ a·a^(−5/2) da < ∞. For χ(u) = u^(1/3), which is not Lipschitz at 0, and y = const_0, χ(x_a) − χ(y_a) = a^(−5/6) for a > 1, which is not integrable.
- *Equality in (a).* For χ = val, x = const_c and y = const_0, ∫ (val(x_a) − val(y_a)) da = c·val(⊤) = m(const_c), and ∫ rd(x_a, y_a) da = abs(c)·val(⊤) = val(⊤)^(1/2)·d(x, y).

(LSABC26, RealFiltration/Basic.lean: RealFiltration.integrable_sub_of_lipschitzWith and RealFiltration.relVal_step_mul_le.)

### 1.4 The distance as an integral over the plane

Let x, y ∈ 𝔉(L).

- (a) The level gap G_(x,y) is nonnegative and integrable on ℝ², and d(x, y)² = 2∫_(ℝ²) G_(x,y).
- (b) *Truncation.* For A ≥ 0 and every a, ∫ G_(x,x^A)(a, b) db = (abs(a) − A)⁺·τ_x(a). Hence d(x, x^A)² = 2∫ (abs(a) − A)⁺·τ_x(a) da. For A = 0, where x^0 = const_0, this is ‖x‖² = 2∫ abs(a)·τ_x(a) da.

Route:

- (a) Substitute b = a − r, for r > 0, in the inner integrals of the definition of d in ContinuousRankLatticesAndFiltrations §5.1. Then ∫_0^∞ I(x, y, r) dr is the integral of rel(x_a, y_b) over the half-plane b < a, and ∫_0^∞ I(y, x, r) dr is that of rel(y_b, x_a) over a < b; the diagonal is null. The integrands are nonnegative, so Tonelli's theorem applies (Mathlib `MeasureTheory.lintegral_prod`), and the total is d(x, y)²/2, finite by ContinuousRankLatticesAndFiltrations §5.1(b). G_(x,y) is measurable, as (a, b) ↦ (x_a, y_b) is strongly measurable (1.1(c)) and rel is continuous (ContinuousRankLatticesAndFiltrations §1.2(a)).
- (b) The truncation is ⊤ for b ≤ −A, x_b for −A < b ≤ A, and ⊥ for b > A. For a > A, G_(x,x^A)(a, b) is val(x_a) for A < b < a and 0 for every other b. For a < −A it is val(⊤) − val(x_a) for a ≤ b ≤ −A and 0 otherwise. For abs(a) ≤ A it vanishes at every b other than b = a = −A, as x_a and (x^A)_b are then comparable in the right order; at that single point it is val(⊤) − val(x_(−A)), which may be positive, so its integral over b is 0. Integrate over a by (a) and Fubini's theorem (Mathlib `MeasureTheory.integral_prod`).

*Needs:* 1.1, 1.2; ContinuousRankLatticesAndFiltrations §§1.2, 3.3 and 5.1; Mathlib `MeasureTheory.lintegral_prod`, `MeasureTheory.integral_prod`.

**Checks.**

- *Constants, and the orientation.* For x = const_1 and y = const_0 with val(⊤) = v > 0, G_(x,y) is v on the triangle 0 < b < a ≤ 1 and 0 elsewhere, so 2∫ G_(x,y) = v = d(const_1, const_0)². The function that takes rel(x_a, y_b) for a < b instead is v on the unbounded region {a ≤ 1, b > 0, a < b} and is not integrable.
- *Exponential tails.* If τ_x(a) ≤ e^(C − abs(a)) for every a, then (b) gives d(x, x^A)² ≤ 2∫ (abs(a) − A)⁺·e^(C − abs(a)) da = 4·e^(C − A). For C = 7/10 and A = 13/10 the integral is 2·e^(−3/5) ≈ 1.0976.
- *Measure algebra.* For the filtration of a square-integrable X (ContinuousRankLatticesAndFiltrations §1.4(b)), (b) is the layer-cake formula for E[((abs(X) − A)⁺)²].

(LSABC26, RealFiltration/Metric.lean: RealFiltration.levelGap, RealFiltration.integrable_levelGap, RealFiltration.dist_sq_eq_integral, RealFiltration.integral_levelGap_truncate, RealFiltration.dist_truncate_sq_eq_integral, RealFiltration.dist_zero_sq_eq_integral and RealFiltration.dist_truncate_sq_le. There the distance is defined by the integral of (a); its agreement with ContinuousRankLatticesAndFiltrations §5.1 is the substitution of the route.)

### Examples

The constant filtrations of a two-element lattice; the families a ↦ {i : a ≤ X_i} in the subsets of a weighted finite set; a decreasing family of the chain [0, 1] that is not left-continuous; level sets of random variables and their atoms; truncations of filtrations with exponential tails.

### Dependencies

1.1 uses ContinuousRankLatticesAndFiltrations §§1.1, 1.2, 1.3 and 3.1; ContinuousRankLatticesAndFiltrationsPartIII §§2.2 and 4.2. 1.2 uses 1.1; ContinuousRankLatticesAndFiltrations §§1.1, 1.3 and 3.1; ContinuousRankLatticesAndFiltrationsPartIII §2.3. 1.3 uses 1.1, 1.2; ContinuousRankLatticesAndFiltrations §§1.2, 5.1 and 5.2; ContinuousRankLatticesAndFiltrationsPartIII §2.1. 1.4 uses 1.1, 1.2; ContinuousRankLatticesAndFiltrations §§1.2, 3.3 and 5.1.

## Layer 2: The sorting inequality of exponent 2

### 2.1 Consequences in a lattice with a pseudometric

Let X be a lattice with a pseudometric d satisfying the sorting inequality of exponent 2.

- (a) *Chains.* If x ≤ y ≤ z, then d(x, y)² + d(y, z)² ≤ d(x, z)².
- (b) *Pythagoras.* d(x ⊓ y, x)² + d(x, x ⊔ y)² = d(x, y)² for all x, y.
- (c) *Maps that keep a distance.* Let X′ be a lattice with a metric satisfying the sorting inequality of exponent 2, and φ : X → X′ monotone with d(φx, φy) ≤ d(x, y) for all x, y. If d(x, y) ≤ d(φx, φy) for some x, y, then φ(x ⊔ y) = φx ⊔ φy and φ(x ⊓ y) = φx ⊓ φy.

Route:

- (a) The sorting inequality at (x, x′, y, y′) = (x, z, y, y) reads d(x, y)² + d(y, z)² ≤ d(x, z)², as x ⊓ y = x, z ⊓ y = y, x ⊔ y = y and z ⊔ y = z.
- (b) At (x, x, y, x) it gives d(x ⊓ y, x)² + d(x ⊔ y, x)² ≤ d(y, x)². At (x, x ⊓ y, x ⊓ y, y) it gives d(x, y)² ≤ d(x, x ⊓ y)² + d(x ⊓ y, y)². Finally d(x ⊓ y, y) ≤ d(x, x ⊔ y), by ContinuousRankLatticesAndFiltrationsPartIII §1.1(a) at (x, x ⊔ y, y, y).
- (c) Put u = φx, v = φy, m = φ(x ⊓ y) and M = φ(x ⊔ y). Monotonicity gives m ≤ u ⊓ v and u ⊔ v ≤ M. By (a) for the chains m ≤ u ⊓ v ≤ u and u ≤ u ⊔ v ≤ M, by (b) in X′ and in X, and by the two hypotheses on distances, d(m, u ⊓ v)² + d(u ⊔ v, M)² + d(u, v)² ≤ d(m, u)² + d(u, M)² ≤ d(x ⊓ y, x)² + d(x, x ⊔ y)² = d(x, y)² ≤ d(u, v)². So m and u ⊓ v, and u ⊔ v and M, are at distance 0, and d is a metric on X′.

*Needs:* ContinuousRankLatticesAndFiltrationsPartIII §1.1.

**Checks.**

- *Euclidean space.* ℝⁿ with the coordinatewise order and the Euclidean distance satisfies the sorting inequality of exponent 2, coordinate by coordinate. There (b) reads Σ_i (x_i − min(x_i, y_i))² + Σ_i (max(x_i, y_i) − x_i)² = Σ_i (x_i − y_i)².
- *Exponent 1 does not give Pythagoras.* The subsets of {1, 2} with d(A, B) the number of elements of A △ B satisfy the sorting inequality of exponent 1 (ContinuousRankLatticesAndFiltrationsPartIII §2.2(e)). For A = {1} and B = {2}, d(A ∩ B, A)² + d(A, A ∪ B)² = 1 + 1 = 2, while d(A, B)² = 4. With the square root of that number as distance the inequality of exponent 2 holds, and (b) reads 1 + 1 = 2.
- *Keeping the distance is needed in (c).* On ℝ², the orthogonal projection φ(p) = ((p₁ + p₂)/2, (p₁ + p₂)/2) onto the diagonal is monotone and 1-Lipschitz. For x = (1, 0) and y = (0, 1), φ(x ⊔ y) = (1, 1), but φx ⊔ φy = (1/2, 1/2); here d(φx, φy) = 0 < √2 = d(x, y).

(LSABC26, RealFiltration/Metric.lean: IsSortingLattice.dist_sq_add_dist_sq_le, IsSortingLattice.dist_inf_sq_add_dist_sup_sq and IsSortingLattice.map_sup_and_inf, stated there for metric spaces. The routes use that d is a metric only on X′ in (c).)

### 2.2 L² points of a shift lattice

In every lattice with a function val, rel and rd are given by the formulas of the Conventions. Items (a)–(f) define shift lattices, their L² points, the shifted relative ranks and the distance of L² points, and give the facts about them that this layer and Layer 3 use. The sorting inequality for L² points follows them.

- (a) *Shift lattices.* A shift lattice is a real-valued lattice L (ContinuousRankLatticesAndFiltrations §1.1), which need not have a least or a greatest element and need not be a complete lattice, with a real number rank, maps shift_s : L → L for s ∈ ℝ and a base point o ∈ L, such that, for all real s, t and all a, b ∈ L, shift_0 is the identity, shift_(s+t) = shift_s ∘ shift_t, shift_s(a) ≤ shift_s(b) exactly when a ≤ b, and val(shift_s a) = val(a) + s·rank, and such that val(o) = 0 and o ≤ shift_s(o) for every s ≥ 0. In a shift lattice every shift_s is an order automorphism with inverse shift_(−s); it preserves ⊓ and ⊔, rel(shift_s a, shift_s b) = rel(a, b) and rd(shift_s a, shift_s b) = rd(a, b). Moreover rank ≥ 0.
- (b) *L² points.* An L² point of a shift lattice L is an F ∈ L that satisfies the chain condition F ≤ shift_s(F) for every s ≥ 0 and such that r ↦ rel(F, shift_r o) and r ↦ rel(o, shift_r F) are integrable on (0, ∞). The base point o is an L² point. If F satisfies the chain condition, then shift_r(F) ≤ shift_(r′)(F) whenever r ≤ r′, and shift_(−s)(F) ≤ F for every s ≥ 0.
- (c) *Shifted relative ranks.* For L² points F, G the shifted relative rank is the function ρ_FG(r) = rel(F, shift_r G) of r ∈ ℝ. For L² points F, G, H, ρ_FG is nonnegative and decreasing, ρ_FF vanishes on [0, ∞), ρ_FH(r + r′) ≤ ρ_FG(r) + ρ_GH(r′) for all real r, r′, and ρ_FG is integrable on (0, ∞).
- (d) *Meets and joins.* If F and G are L² points, so are F ⊓ G and F ⊔ G.
- (e) *The distance.* For L² points F, G, d(F, G) = (2∫_0^∞ (ρ_FG(r) + ρ_GF(r)) dr)^(1/2), where the integrand is nonnegative and integrable by (c). d is a pseudometric on the L² points.
- (f) *Rank distance.* For L² points F, G, rd(F, G) ≤ rank^(1/2)·d(F, G). Hence d(F, G) = 0 only when F = G, and d is a metric on the L² points.

*The sorting inequality.* Let L be a shift lattice with base point o. For L² points F, G, F′, G′,

    d(F ⊓ G, F′ ⊓ G′)² + d(F ⊔ G, F′ ⊔ G′)² ≤ d(F, F′)² + d(G, G′)².

So the L² points, which form a sublattice of L by (d), satisfy the sorting inequality of exponent 2 for the pseudometric d of (e), and 2.1 applies to them. The case F′ = G′ = H reads d(F ⊓ G, H)² + d(F ⊔ G, H)² ≤ d(F, H)² + d(G, H)². Lean: `IsShiftLattice`, `IsSquareIntegrablePoint` and `shiftDist` for the definitions of (a), (b) and (e), and `IsShiftLattice.shiftDist_inf_sq_add_shiftDist_sup_sq_le` for the inequality.

Route:

- *Rules of relative rank.* Let a, b, c, w, w′ lie in a real-valued lattice. val is an isotone valuation, as it is modular and increasing (ContinuousRankLatticesAndFiltrations §1.1). So the rules of ContinuousRankLatticesAndFiltrationsPartIII §2.1 and §2.2 hold: rel(a, b) ≥ 0 and rel(a, b) = val(a ⊔ b) − val(b) (its §2.1(b)); rel(a, c) ≤ rel(a, b) + rel(b, c), the triangle inequality for rel (its §2.1(d)); rel increases in its first argument and decreases in its second (its §2.1(e)); rel(a, b ⊓ c) ≤ rel(a, b) + rel(a, c) (its §2.1(f)); and rd(a, b) = val(a) + val(b) − 2val(a ⊓ b) = rel(a, b) + rel(b, a) (its §2.2(a)). Two more rules:
  - rel(b ⊔ c, a) ≤ rel(b, a) + rel(c, a): by modularity at a ⊔ b and a ⊔ c, the right side minus the left is val((a ⊔ b) ⊓ (a ⊔ c)) − val(a) ≥ 0;
  - if w′ ≤ w and a ≤ b, then val(w′ ⊓ b) − val(w′ ⊓ a) ≤ val(w ⊓ b) − val(w ⊓ a): as a ≤ b, (w ⊓ b) ⊓ a = w ⊓ a, so the two sides are rel(w′ ⊓ b, a) and rel(w ⊓ b, a), and rel increases in its first argument.
- (a) By the flow law, shift_s ∘ shift_(−s) and shift_(−s) ∘ shift_s equal shift_0, the identity, so shift_s is a bijection with inverse shift_(−s). It preserves and reflects the order, so it is an order automorphism, and it carries least upper bounds and greatest lower bounds to least upper bounds and greatest lower bounds: shift_s(a ⊓ b) = shift_s(a) ⊓ shift_s(b) and shift_s(a ⊔ b) = shift_s(a) ⊔ shift_s(b). So val(shift_s a ⊓ shift_s b) = val(a ⊓ b) + s·rank and val(shift_s a ⊔ shift_s b) = val(a ⊔ b) + s·rank, and the term s·rank cancels in rel and in rd. Finally o ≤ shift_1(o) and val is increasing, so 0 = val(o) ≤ val(shift_1 o) = rank.
- (b) o satisfies the chain condition by (a), and rel(o, shift_r o) = 0 for r ≥ 0, as o ≤ shift_r(o); so for F = o both functions of the definition vanish on (0, ∞). If F satisfies the chain condition and r ≤ r′, apply shift_r to F ≤ shift_(r′−r)(F) and use the flow law; for s ≥ 0, apply shift_(−s) to F ≤ shift_s(F).
- (c) ρ_FG ≥ 0, and it is decreasing because r ↦ shift_r(G) is increasing by (b) and rel decreases in its second argument. For r ≥ 0, ρ_FF(r) = 0, as F ≤ shift_r(F). By the triangle inequality for rel at shift_r(G) and by (a), ρ_FH(r + r′) ≤ rel(F, shift_r G) + rel(shift_r G, shift_r(shift_(r′) H)) = ρ_FG(r) + ρ_GH(r′). The same inequality for the L² points F, o, G at r = r′ = s/2 gives ρ_FG(s) ≤ rel(F, shift_(s/2) o) + rel(o, shift_(s/2) G), and the right side is integrable on s ∈ (0, ∞) by the definition of L² points and the substitution s = 2r. ρ_FG is measurable, being decreasing (Mathlib `Antitone.measurable`), so it is integrable on (0, ∞) (Mathlib `MeasureTheory.Integrable.mono'`).
- (d) For s ≥ 0, F ⊓ G ≤ shift_s(F) ⊓ shift_s(G) = shift_s(F ⊓ G) by (a), and likewise for ⊔. By (a) and the rules of relative rank, for every real r, rel(F ⊓ G, shift_r o) ≤ rel(F, shift_r o), rel(o, shift_r(F ⊓ G)) = rel(o, shift_r F ⊓ shift_r G) ≤ rel(o, shift_r F) + rel(o, shift_r G), rel(F ⊔ G, shift_r o) ≤ rel(F, shift_r o) + rel(G, shift_r o) and rel(o, shift_r(F ⊔ G)) ≤ rel(o, shift_r F). The right sides are integrable on (0, ∞). The left sides are decreasing in r, as r ↦ shift_r(o), r ↦ shift_r(F ⊓ G) and r ↦ shift_r(F ⊔ G) are increasing by (b), so they are measurable (Mathlib `Antitone.measurable`) and integrable on (0, ∞) (Mathlib `MeasureTheory.Integrable.mono'`).
- (e) By (c) the integrand is nonnegative and integrable on (0, ∞), so d(F, G) is a nonnegative real number. It is symmetric in F and G, and d(F, F) = 0 since ρ_FF vanishes on [0, ∞). For the triangle inequality let F, G, H be L² points and s, t > 0 with s + t = 1. For u > 0, (c) gives ρ_FH(u) ≤ ρ_FG(su) + ρ_GH(tu) and ρ_HF(u) ≤ ρ_HG(tu) + ρ_GF(su). Integrate over u > 0: the substitution r = su maps (0, ∞) onto itself and multiplies integrals by 1/s and preserves integrability (Mathlib `MeasureTheory.integral_comp_mul_left_Ioi`, `MeasureTheory.integrableOn_Ioi_comp_mul_left_iff`), and likewise for t, so d(F, H)² ≤ d(F, G)²/s + d(G, H)²/t. If d(F, G) and d(G, H) are positive, s = d(F, G)/(d(F, G) + d(G, H)) makes the right side (d(F, G) + d(G, H))². If d(F, G) = 0, let s tend to 0, and if d(G, H) = 0, let s tend to 1. In every case d(F, H) ≤ d(F, G) + d(G, H).
- (f) For h ≥ 0 put σ(h) = ρ_FG(h) + ρ_GF(h). Then σ ≥ 0 by (c), and σ(0) = rel(F, G) + rel(G, F) = rd(F, G) by the rules of relative rank. Let h ≥ 0, P = shift_(−h)(F) and Q = shift_(−h)(G), so that P ≤ F and Q ≤ G by (b), and F = shift_h(P), G = shift_h(Q). By (a), ρ_FG(0) − ρ_FG(h) = val(F ⊓ shift_h G) − val(F ⊓ G) = val(P ⊓ G) − val(P ⊓ Q), and ρ_GF(0) − ρ_GF(h) = val(G ⊓ shift_h F) − val(G ⊓ F) = h·rank + val(F ⊓ Q) − val(F ⊓ G). The last rule of relative rank, for P ≤ F and Q ≤ G, bounds the first difference by val(F ⊓ G) − val(F ⊓ Q). Adding, σ(0) − σ(h) ≤ h·rank, so σ(h) ≥ max(rd(F, G) − h·rank, 0) for every h ≥ 0. If rank > 0, then d(F, G)² = 2∫_0^∞ σ(h) dh ≥ 2∫_0^∞ max(rd(F, G) − h·rank, 0) dh = rd(F, G)²/rank. If rank = 0, then σ ≥ rd(F, G) on (0, ∞), and σ is integrable there by (c), so rd(F, G) = 0. As rank ≥ 0 by (a), in both cases rd(F, G) ≤ rank^(1/2)·d(F, G). If d(F, G) = 0, then rd(F, G) = 0 and F = G, as rd is a metric (ContinuousRankLatticesAndFiltrations §1.2(b)); with (e), d is a metric.
- *The inequality.* For r ≥ 0, apply ContinuousRankLatticesAndFiltrationsPartIII §2.1(h), for the isotone valuation val, to (a, a′, b, b′) = (F, G, shift_r F′, shift_r G′). As shift_r preserves ⊓ and ⊔ (a), this reads ρ_(F⊓G, F′⊓G′)(r) + ρ_(F⊔G, F′⊔G′)(r) ≤ ρ_(F F′)(r) + ρ_(G G′)(r). Do the same with (F′, G′, shift_r F, shift_r G). F ⊓ G, F′ ⊓ G′, F ⊔ G and F′ ⊔ G′ are L² points by (d), so all these functions are integrable on (0, ∞) by (c). Integrate over r > 0 and add, by the definition of d in (e).

*Needs:* ContinuousRankLatticesAndFiltrations §§1.1 and 1.2; ContinuousRankLatticesAndFiltrationsPartIII §§2.1 and 2.2; Mathlib `Antitone.measurable`, `MeasureTheory.Integrable.mono'`, `MeasureTheory.integral_comp_mul_left_Ioi`, `MeasureTheory.integrableOn_Ioi_comp_mul_left_iff`.

**Checks.**

- *Euclidean space.* ℝⁿ with the coordinatewise order, val the sum of the coordinates, rank n, shift_s(F) = F + s·(1, …, 1) and base point 0 is a shift lattice: val is modular and strictly increasing, and a monotone sequence on which val is bounded is bounded in each coordinate and converges coordinatewise. Here rel(F, G) = Σ_i max(F_i − G_i, 0) and ρ_FG(r) = Σ_i max(F_i − G_i − r, 0). Every point is an L² point, as the two functions of (b) vanish for large r, and d is Euclidean, as 2∫_0^∞ max(t − r, 0) dr = max(t, 0)² for real t. So the inequality is, in each coordinate, (min(f, g) − min(f′, g′))² + (max(f, g) − max(f′, g′))² ≤ (f − f′)² + (g − g′)². For f = 0, g = 3, f′ = 2 and g′ = 1 this reads 1 + 1 ≤ 4 + 4.
- *The flow in one direction.* ℝ² with the coordinatewise order, val(a, b) = a + b, rank 1, shift_s(a, b) = (a + s, b) and base point o = (0, 0) is a shift lattice whose flow moves only the first coordinate. Every point satisfies the chain condition, but rel((a, b), shift_r o) = max(a − r, 0) + max(b, 0) and rel(o, shift_r(a, b)) = max(−a − r, 0) + max(−b, 0) are both integrable on (0, ∞) exactly when b = 0. So the L² points form the chain {(a, 0)}, with d((a, 0), (a′, 0)) = abs(a − a′), and the inequality is the case n = 1 of the previous Check.
- *Equality in (f).* In ℝⁿ, if F − G = t·(1, …, 1), then rd(F, G) = n·abs(t) and d(F, G) = n^(1/2)·abs(t), so rd(F, G) = rank^(1/2)·d(F, G). If F − G = (1, 0, …, 0), then rd(F, G) = d(F, G) = 1 < n^(1/2) = rank^(1/2)·d(F, G) for n > 1.

(LSABC26, RealFiltration/Metric.lean, the instance of the sorting inequality of exponent 2 for filtrations, by the same integration of the relative-rank inequality. The statement for shift lattices is this roadmap's.)

### 2.3 L² filtrations with levelwise meets and joins

𝔉(L), with the levelwise meets and joins and the distance d of ContinuousRankLatticesAndFiltrations §5.1, satisfies the sorting inequality of exponent 2:

    d(x ⊓ y, x′ ⊓ y′)² + d(x ⊔ y, x′ ⊔ y′)² ≤ d(x, x′)² + d(y, y′)²  for x, x′, y, y′ ∈ 𝔉(L).

Consequently:

- (a) d(x ⊓ y, x′ ⊓ y′) ≤ d(x, x′) + d(y, y′) and d(x ⊔ y, x′ ⊔ y′) ≤ d(x, x′) + d(y, y′), so ⊓ and ⊔ are uniformly continuous on 𝔉(L) × 𝔉(L).
- (b) d(x ⊓ y, x)² + d(x, x ⊔ y)² = d(x, y)², and d(x, y)² + d(y, z)² ≤ d(x, z)² whenever x ≤ y ≤ z.
- (c) Let L′ be a continuous rank lattice and φ : 𝔉(L) → 𝔉(L′) monotone with d(φx, φy) ≤ d(x, y) for all x, y. If d(φx, φy) = d(x, y), then φ(x ⊔ y) = φx ⊔ φy and φ(x ⊓ y) = φx ⊓ φy.

Lean: `filtrationDist_inf_sq_add_filtrationDist_sup_sq_le`, for the inequality.

The inequality and (a)–(c) rest on a description of 𝔉(L) as the set of L² points of a shift lattice. Let L_0 be the set of decreasing families y : ℝ → L with y_a = ⨅_(b<a) y_b for every a and with f_y(a) = val(y_a) − val(⊤)·[a ≤ 0] integrable on ℝ. Order L_0 levelwise, and put val_0(y) = ∫ f_y(a) da, rank val(⊤), shift_s(y)_a = y_(a−s) and base point const_0. rel_0 is the relative rank of val_0.

- (d) *Families as a shift lattice.* The levelwise meet and the levelwise join of two elements of L_0 lie in L_0, so they are its meet and join, and L_0, with val_0, rank val(⊤), the shifts shift_s and the base point const_0, is a shift lattice.
- (e) *Its L² points.* The L² points of L_0 are exactly the L² filtrations of L. For x, y ∈ 𝔉(L) and real r, ρ_xy(r) = I(x, y, r), the integrated relative rank of ContinuousRankLatticesAndFiltrations §5.1, so that on 𝔉(L) the distance of 2.2(e) is the distance d of ContinuousRankLatticesAndFiltrations §5.1. In particular x ⊓ y and x ⊔ y lie in 𝔉(L) for all x, y ∈ 𝔉(L).

Route:

- *The inequality and (a)–(c).* By (d) and (e), 𝔉(L) is the set of L² points of the shift lattice L_0, whose meets and joins are levelwise and whose distance on its L² points is d. Apply the inequality of 2.2 in L_0. Then 2.1(a), (b) give (b), and 2.1(c) gives (c), as d is a metric on 𝔉(L′) (ContinuousRankLatticesAndFiltrations §5.3). Part (a) is ContinuousRankLatticesAndFiltrationsPartIII §1.1(a), (b).
- (d) *Meets and joins.* Let y, z ∈ L_0. Their levelwise meet and join are decreasing. The meet is left-continuous, as meets commute: ⨅_(b<a) (y_b ⊓ z_b) = (⨅_(b<a) y_b) ⊓ (⨅_(b<a) z_b) = y_a ⊓ z_a. For the join, ⨅_(b<a) (y_b ⊔ z_b) ≥ y_a ⊔ z_a. Conversely, for b, b′ < a and b″ = max(b, b′) < a, the meet ⨅_(b<a) (y_b ⊔ z_b) lies below y_(b″) ⊔ z_(b″) ≤ y_b ⊔ z_(b′). So it lies below ⨅_(b<a) ⨅_(b′<a) (y_b ⊔ z_(b′)) = ⨅_(b<a) (y_b ⊔ z_a) = y_a ⊔ z_a, by the distributive law over codirected meets (ContinuousRankLatticesAndFiltrations §1.3(d)), applied to the decreasing families (z_(b′))_(b′<a) and (y_b)_(b<a). For integrability, modularity at each level gives f_(y⊓z) + f_(y⊔z) = f_y + f_z, with y ⊓ z and y ⊔ z levelwise. As 0 = val(⊥) ≤ val ≤ val(⊤) (ContinuousRankLatticesAndFiltrations §1.1), for a > 0 these four functions are nonnegative and f_(y⊓z) ≤ f_y, and for a ≤ 0 they are nonpositive and f_(y⊔z) ≥ f_y. So abs(f_(y⊓z)) and abs(f_(y⊔z)) are at most abs(f_y) + abs(f_z) everywhere. They are measurable, as a ↦ val(y_a ⊓ z_a) and a ↦ val(y_a ⊔ z_a) are decreasing (Mathlib `Antitone.measurable`), so they are integrable (Mathlib `MeasureTheory.Integrable.mono'`).
- (d) *The function val_0.* val_0 is modular, by modularity of val at each level and linearity of the integral, and it is increasing. It is strictly increasing: let y ≤ z in L_0 with y ≠ z, and a with y_a < z_a, so that δ = val(z_a) − val(y_a) > 0 (ContinuousRankLatticesAndFiltrations §1.1). As b increases to a, y_b → y_a and z_b → z_a for rd by 1.1(b), and abs(val(u) − val(v)) ≤ rd(u, v), as val(u ⊓ v) ≤ val(u), val(v) ≤ val(u ⊔ v). So val(z_b) − val(y_b) ≥ δ/2 on some interval (a − ε, a] with ε > 0, and it is nonnegative everywhere; hence val_0(z) − val_0(y) ≥ εδ/2 > 0.
- (d) *Monotone sequences.* Let (y^n) be an increasing sequence in L_0 with val_0(y^n) ≤ B for every n. Put j_a = ⨆_n (y^n)_a and z_a = ⨅_(b<a) j_b. Then j and z are decreasing, and z is left-continuous: ⨅_(b<a) z_b = ⨅_(b<a) ⨅_(b′<b) j_(b′) = ⨅_(b′<a) j_(b′) = z_a. Also (y^n)_a = ⨅_(b<a) (y^n)_b ≤ z_a, so z lies above every y^n. By 1.1(a), z_a is the limit of j_b as b increases to a, so z_a = j_a wherever j is continuous, that is outside a countable set by 1.1(c). By condition (iii) of ContinuousRankLatticesAndFiltrations §1.1 and by ContinuousRankLatticesAndFiltrations §1.3(a), val((y^n)_a) → val(j_a) for every a. So f_(y^n) increases to f_z almost everywhere. The functions f_(y^n) − f_(y^0) are nonnegative, with integrals val_0(y^n) − val_0(y^0) ≤ B − val_0(y^0), so by Fatou's lemma (Mathlib `MeasureTheory.lintegral_liminf_le`) the function f_z − f_(y^0), measurable as z and y^0 are decreasing, is integrable; hence f_z is integrable and z ∈ L_0. As f_(y^0) ≤ f_(y^n) ≤ f_z, dominated convergence (Mathlib `MeasureTheory.tendsto_integral_of_dominated_convergence`) with the bound abs(f_(y^0)) + abs(f_z) gives val_0(y^n) → val_0(z). This is condition (iii) of ContinuousRankLatticesAndFiltrations §1.1 for L_0. For condition (iv), let (y^n) be decreasing with val_0(y^n) ≥ B for every n, and put z_a = ⨅_n (y^n)_a. It lies below every y^n, it is decreasing, and it is left-continuous, as meets commute: ⨅_(b<a) z_b = ⨅_n ⨅_(b<a) (y^n)_b = z_a. By condition (iv) of ContinuousRankLatticesAndFiltrations §1.1 and by ContinuousRankLatticesAndFiltrations §1.3(b), val((y^n)_a) → val(z_a) for every a. Fatou's lemma, applied to f_(y^0) − f_(y^n), and dominated convergence conclude as before.
- (d) *Shifts and base point.* shift_s(y) is decreasing and left-continuous, and f_(shift_s y)(a) = f_y(a − s) + val(⊤)·([a − s ≤ 0] − [a ≤ 0]). The last term is val(⊤) times the indicator function of (0, s] for s ≥ 0, and minus val(⊤) times that of (s, 0] for s < 0; its integral is s·val(⊤). So shift_s(y) ∈ L_0 and val_0(shift_s y) = val_0(y) + s·val(⊤). shift_0 is the identity, shift_(s+t) = shift_s ∘ shift_t, and shift_s(y) ≤ shift_s(z) exactly when y ≤ z, for y, z ∈ L_0. const_0 is ⊤ on (−∞, 0] and ⊥ on (0, ∞), so it is decreasing and left-continuous, and f_(const_0) vanishes; so const_0 ∈ L_0 and val_0(const_0) = 0. Finally shift_s(const_0) = const_s ≥ const_0 for s ≥ 0.
- (e) Every y ∈ L_0 satisfies the chain condition of 2.2(b), as y_a ≤ y_(a−s) for s ≥ 0. For y, z ∈ L_0, rel_0(y, z) = val_0(y) − val_0(y ⊓ z) = ∫ rel(y_a, z_a) da, as meets are levelwise by (d). Here shift_r(const_0) = const_r, which is ⊤ for a ≤ r and ⊥ for a > r, and rel(u, ⊤) = 0, rel(u, ⊥) = val(u), rel(⊤, u) = val(⊤) − val(u) and rel(⊥, u) = 0 for u ∈ L. So rel_0(y, shift_r const_0) = ∫_(a>r) val(y_a) da and rel_0(const_0, shift_r y) = ∫_(a≤0) (val(⊤) − val(y_(a−r))) da = ∫_(b≤−r) (val(⊤) − val(y_b)) db. These are nonnegative and decreasing in r, and by Tonelli's theorem (Mathlib `MeasureTheory.lintegral_prod`) their integrals over r > 0 are ∫_(a>0) a·val(y_a) da and ∫_(b<0) abs(b)·(val(⊤) − val(y_b)) db. So y is an L² point of L_0 exactly when conditions (5) and (6) of ContinuousRankLatticesAndFiltrations §3.1 hold. Conditions (1) and (2) hold for every y ∈ L_0, and (5) and (6) imply (3) and (4) by 1.2(a); so the L² points of L_0 are the elements of L_0 that are L² filtrations. Conversely every x ∈ 𝔉(L) lies in L_0: abs(f_x(a)) = τ_x(a) for every a, which is integrable by 1.2(c), and f_x is measurable, being a decreasing function plus a step function. For x, y ∈ 𝔉(L), ρ_xy(r) = rel_0(x, shift_r y) = ∫ rel(x_a, y_(a−r)) da = I(x, y, r), and the formula of 2.2(e) becomes that of d in ContinuousRankLatticesAndFiltrations §5.1. Finally x ⊓ y and x ⊔ y are L² points of L_0 by 2.2(d), and they are the levelwise meet and join by (d).

*Needs:* 1.1, 1.2, 2.1, 2.2; ContinuousRankLatticesAndFiltrationsPartIII §1.1; ContinuousRankLatticesAndFiltrations §§1.1, 1.3, 3.1, 3.2, 5.1 and 5.3; Mathlib `Antitone.measurable`, `MeasureTheory.Integrable.mono'`, `MeasureTheory.lintegral_liminf_le`, `MeasureTheory.tendsto_integral_of_dominated_convergence`, `MeasureTheory.lintegral_prod`.

**Checks.**

- *Two lines.* In K² with normalised dimension, x = 1_(ℓ₁) and y = 1_(ℓ₂) for distinct lines have x ⊓ y = const_0 and x ⊔ y = const_1. Then d(x ⊓ y, x)² + d(x, x ⊔ y)² = 1/2 + 1/2 = 1 = d(x, y)² (ContinuousRankLatticesAndFiltrations §5.1, Checks).
- *The exponent 2 cannot be raised.* For the same x, y and x′ = y′ = const_0, the inequality of exponent p reads d(const_0, const_0)^p + d(const_1, const_0)^p ≤ d(1_(ℓ₁), const_0)^p + d(1_(ℓ₂), const_0)^p, that is 1 ≤ 2·(1/2)^(p/2), which fails for every p > 2.
- *The levelwise join is not the convolution.* 1_ℓ ⊔ 1_ℓ = 1_ℓ, while 1_ℓ ∗ 1_ℓ = 2·1_ℓ (ContinuousRankLatticesAndFiltrations §7.1, Checks). For distinct lines, 1_(ℓ₁) ⊔ 1_(ℓ₂) = const_1 = 1_(ℓ₁) ∗ 1_(ℓ₂).
- *Constants in L_0.* For L = {⊥ < ⊤} with val(⊤) = v, const_e lies in L_0 with val_0(const_e) = e·v, and shift_s(const_e) = const_(e+s). By (e), ρ_(const_1, const_0)(r) = I(const_1, const_0, r) = v·max(1 − r, 0) and ρ_(const_0, const_1)(r) = 0 for r ≥ 0, so d(const_1, const_0)² = 2∫_0^1 v·(1 − r) dr = v, as in 1.4, Checks.
- *Integrable random variables.* In the measure algebra of a probability space (ContinuousRankLatticesAndFiltrations §1.4(b)), the family a ↦ [X ≥ a] of an integrable X is decreasing and left-continuous, as [X ≥ a] is the intersection of the [X ≥ b] for b < a, and it lies in L_0, as ∫ abs(P(X ≥ a) − [a ≤ 0]) da = E[X⁺] + E[X⁻] = E[abs(X)]; val_0 of it is E[X]. By (e) it is an L² point exactly when E[X²] < ∞, as ∫_(a>0) a·P(X ≥ a) da = E[(X⁺)²]/2 and ∫_(a<0) abs(a)·P(X < a) da = E[(X⁻)²]/2. 3.2, Checks, gives an X with E[X] = 2 and E[X²] = ∞.

(LSABC26, RealFiltration/Metric.lean, the instance of the sorting inequality of exponent 2 for filtrations; RealFiltration/Basic.lean, the lattice of filtrations with levelwise joins and meets.) Classical comparison: for a bounded modular lattice of finite length with a rank function, the lattice of ℝ-filtrations with levelwise meets and joins (Cor18, 2.2.9), and the distance d(f, g)² = ⟨f, f⟩ + ⟨g, g⟩ − 2⟨f, g⟩ of the pairing ⟨f, g⟩, which is M(f, g) (Cor18, 2.3.1 and 2.3.7).

### Examples

Euclidean space and the flow in one direction on ℝ²; the subsets of {1, 2} with the count of the symmetric difference and with its square root; the two-line configuration of K², where the exponent 2 is sharp; the projection of ℝ² onto its diagonal; constants and integrable random variables in the shift lattice L_0.

### Dependencies

2.1 uses ContinuousRankLatticesAndFiltrationsPartIII §1.1. 2.2 uses ContinuousRankLatticesAndFiltrations §§1.1 and 1.2; ContinuousRankLatticesAndFiltrationsPartIII §§2.1 and 2.2. 2.3 uses 1.1, 1.2, 2.1, 2.2; ContinuousRankLatticesAndFiltrationsPartIII §1.1; ContinuousRankLatticesAndFiltrations §§1.1, 1.3, 3.1, 3.2, 5.1 and 5.3.

## Layer 3: Dominated and monotone convergence

### 3.1 Dominated convergence

Let x, u, v and w_0, w_1, … lie in 𝔉(L). Suppose that for almost every a, (w_i)_a → x_a as i → ∞ and u_a ≤ (w_i)_a ≤ v_a for every i. Then d(w_i, x) → 0. Lean: `tendsto_filtrationDist_of_ae_tendsto_of_ae_mem_Icc`.

In particular this holds when, for some y ∈ 𝔉(L), almost every a and every i, (w_i)_a lies between y_a ⊓ x_a and y_a ⊔ x_a: take u = x ⊓ y and v = x ⊔ y, which lie in 𝔉(L) (2.3(e)).

Route. By 1.4(a), d(w_i, x)² = 2∫ G_(w_i, x), and it suffices that this integral tends to 0.

- *Order passes to the limit.* The order of L is closed for rd: a ≤ b exactly when a ⊓ b = a, and ⊓ is continuous (ContinuousRankLatticesAndFiltrations §1.2(c)). So u_a ≤ x_a ≤ v_a for almost every a.
- *Domination.* rel increases in its first argument and decreases in its second (ContinuousRankLatticesAndFiltrationsPartIII §2.1(e)). For b < a, G_(w_i, x)(a, b) = rel((w_i)_a, x_b) ≤ rel(v_a, u_b) = G_(v,u)(a, b). For a ≤ b, G_(w_i, x)(a, b) = rel(x_b, (w_i)_a) ≤ rel(v_b, u_a) = G_(u,v)(a, b). So G_(w_i, x) ≤ G_(v,u) + G_(u,v) almost everywhere on ℝ², which is integrable by 1.4(a).
- *Pointwise limit.* rel is continuous (ContinuousRankLatticesAndFiltrations §1.2(a)), so at almost every (a, b), G_(w_i, x)(a, b) → G_(x,x)(a, b), which is 0 since x is decreasing.
- Dominated convergence (Mathlib `MeasureTheory.tendsto_integral_of_dominated_convergence`) concludes.

*Needs:* 1.4, 2.3; ContinuousRankLatticesAndFiltrations §§1.2 and 5.1; ContinuousRankLatticesAndFiltrationsPartIII §2.1; Mathlib `MeasureTheory.tendsto_integral_of_dominated_convergence`.

**Checks.**

- *Measure algebra.* For the filtrations of random variables this is dominated convergence in L²: X_i → X almost surely with U ≤ X_i ≤ V for square-integrable U, V gives E[(X_i − X)²] → 0.
- *Domination is needed.* In the measure algebra of Lebesgue measure on [0, 1], the filtrations w_n of X_n = n·1_([0, 1/n²]) converge to const_0 at every level, but d(w_n, const_0)² = E[X_n²] = 1. An L² filtration v above every w_n at almost every level a > 0 would have val(v_a) ≥ λ(sup_n X_n ≥ a) there, and ∫_0^∞ a·λ(sup_n X_n ≥ a) da = E[(sup_n X_n)²]/2 = ∞, as Σ_n n²·(1/n² − 1/(n + 1)²) diverges.
- *Truncations.* The truncations x^A lie levelwise between const_0 ⊓ x and const_0 ⊔ x, and (x^A)_a = x_a once A > abs(a). So x^A → x as A → ∞.

(LSABC26, RealFiltration/Metric.lean: RealFiltration.tendsto_of_tendsto_step, which is the particular case above, and RealFiltration.tendsto_truncate.)

### 3.2 Monotone convergence of L² points

Let L be a shift lattice with base point o, and (F_n) an increasing sequence of L² points with d(F_n, o) bounded. Then the F_n have a least upper bound F in L, F is an L² point, and d(F_n, F) → 0. Dually, a decreasing sequence of L² points with d(F_n, o) bounded has a greatest lower bound in L, which is an L² point and the limit of the sequence. Lean: `IsShiftLattice.exists_isLUB_tendsto_shiftDist_of_monotone`, for increasing sequences.

The L² points, the distance d and the base point o are those of 2.2(a), (b) and (e). Through 2.3(d), (e), 3.3 is the case of filtrations.

Route:

- *The bound.* val(F_n) = val(F_n) − val(o) ≤ rd(F_n, o) ≤ rank^(1/2)·d(F_n, o) (2.2(f)). So val(F_n) is bounded, and by condition (iii) of ContinuousRankLatticesAndFiltrations §1.1 and by ContinuousRankLatticesAndFiltrations §1.3(a) the F_n have a least upper bound F with val(F_n) → val(F). So rd(F_n, F) = val(F) − val(F_n) → 0.
- *Chain condition.* F_n ≤ shift_s(F_n) ≤ shift_s(F) for s ≥ 0, so F ≤ shift_s(F).
- *Integrability.* rel changes by at most rd when either argument moves (ContinuousRankLatticesAndFiltrations §1.2(a)), and the shifts preserve rd (2.2(a)). So rel(F_n, shift_r o) → rel(F, shift_r o) and rel(o, shift_r F_n) → rel(o, shift_r F) for every r. Their integrals over r > 0 are at most d(F_n, o)²/2, by the definition of d in 2.2(e). By Fatou's lemma (Mathlib `MeasureTheory.lintegral_liminf_le`) those of F are finite, so F is an L² point.
- *Convergence.* For r ≥ 0, ρ_(F_n F)(r) = rel(F_n, shift_r F) = 0, as F_n ≤ F ≤ shift_r(F). Also ρ_(F F_n)(r) = rel(F, shift_r F_n) tends to rel(F, shift_r F) = 0 and is at most ρ_(F F_0)(r), which is integrable on (0, ∞) (2.2(c)). Dominated convergence (Mathlib `MeasureTheory.tendsto_integral_of_dominated_convergence`) gives d(F_n, F) → 0.
- *Decreasing sequences.* −val(F_n) = val(o) − val(F_n) ≤ rd(F_n, o) ≤ rank^(1/2)·d(F_n, o) (2.2(f)), so val(F_n) is bounded below, and condition (iv) of ContinuousRankLatticesAndFiltrations §1.1 with ContinuousRankLatticesAndFiltrations §1.3(a) gives the greatest lower bound F, with val(F_n) → val(F). Since each shift_s is an order automorphism (2.2(a)), F ≤ ⨅_n shift_s(F_n) = shift_s(F). In the last step ρ_(F F_n) vanishes and ρ_(F_n F) ≤ ρ_(F_0 F).

*Needs:* 2.2; ContinuousRankLatticesAndFiltrations §§1.1, 1.2 and 1.3; Mathlib `MeasureTheory.lintegral_liminf_le`, `MeasureTheory.tendsto_integral_of_dominated_convergence`.

**Checks.**

- *Boundedness is needed.* On ℝ with shift_s(a) = a + s, rank 1 and base point 0, a shift lattice (the case n = 1 of the Euclidean Check of 2.2), F_n = n increases with d(F_n, 0) = n, and it has no upper bound.
- *A bound on val is not enough.* In the measure algebra of Lebesgue measure on [0, 1], let X ≥ 1 have P(X ≥ a) = a^(−2) for a ≥ 1, so that E[X] = 2 and E[X²] = ∞. In the shift lattice L_0 of 2.3(d), the filtrations of min(X, n) are increasing L² points with val_0 = E[min(X, n)] = 2 − 1/n < 2, but d(·, const_0)² = E[min(X, n)²] = 1 + 2·log n → ∞. Their least upper bound there is the filtration of X, which lies in L_0, as E[X] is finite, and is not an L² point.

(LSABC26, RealFiltration/Metric.lean, RealFiltration.exists_tendsto_of_monotone_or_antitone, for filtrations, where the limit is formed levelwise and regularised on the left. The statement for shift lattices is this roadmap's.)

### 3.3 Monotone convergence of filtrations

Let (x_n) be an increasing sequence in 𝔉(L) with d(x_n, const_0) bounded. Then x_n → x for d, where x_a = ⨅_(b<a) ⨆_n (x_n)_b; this x is the least left-continuous decreasing family above every x_n, and it lies in 𝔉(L). Dually, a decreasing sequence in 𝔉(L) with d(x_n, const_0) bounded converges to its levelwise meet a ↦ ⨅_n (x_n)_a. Lean: `isSquareIntegrableFiltration_iInf_iSup_and_tendsto_of_monotone`, for increasing sequences.

Route. By 2.3(d), (e), 𝔉(L) is the set of L² points of the shift lattice L_0 of 2.3, whose elements are the left-continuous decreasing families y with f_y(a) = val(y_a) − val(⊤)·[a ≤ 0] integrable, ordered levelwise, with base point const_0 and distance d on its L² points; apply 3.2. The family x of the statement is decreasing and left-continuous, by ContinuousRankLatticesAndFiltrations §1.3. It lies above every x_n, as (x_n)_a = ⨅_(b<a) (x_n)_b, and below every left-continuous decreasing upper bound. It lies between x_0 and the least upper bound given by 3.2, so f_x, which is measurable as x is decreasing, lies between two integrable functions; hence x lies in L_0, where it is therefore the least upper bound. The levelwise meet of a decreasing sequence is left-continuous, since meets commute.

*Needs:* 2.3, 3.2; ContinuousRankLatticesAndFiltrations §§1.3, 3.1 and 5.1.

With 2.3 and the completeness criterion of ContinuousRankLatticesAndFiltrationsPartIII §1.2, which asks only that monotone Cauchy sequences converge, 3.3 gives a second proof that 𝔉(L) is complete, the theorem of ContinuousRankLatticesAndFiltrations §6.2: a Cauchy sequence is bounded.

**Checks.**

- *The left regularisation is needed.* For val(⊤) > 0, const_(−1/n) increases with d(const_(−1/n), const_0) = val(⊤)^(1/2)/n. Its levelwise join is ⊤ for a < 0 and ⊥ for a ≥ 0, which is not left-continuous at 0; the limit is const_0, whose value at 0 is ⊤.
- *Weighted subsets.* For the families a ↦ {i : a ≤ X_i} of the subsets of a weighted finite set (5.3), an increasing sequence corresponds to coordinatewise increasing X^(n), bounded exactly when the X^(n) are bounded, and the limit corresponds to their coordinatewise supremum.

(LSABC26, RealFiltration/Metric.lean: RealFiltration.exists_tendsto_of_monotone_or_antitone and the completeness instance after it.)

### Examples

Dominated convergence in L² of a probability space; the escaping spikes n·1_([0, 1/n²]); truncations; the truncations min(X, n) of a variable with finite mean and infinite second moment; const_(−1/n) increasing to const_0.

### Dependencies

3.1 uses 1.4, and 2.3 for its particular case; ContinuousRankLatticesAndFiltrations §§1.2 and 5.1; ContinuousRankLatticesAndFiltrationsPartIII §2.1. 3.2 uses 2.2; ContinuousRankLatticesAndFiltrations §§1.1, 1.2 and 1.3. 3.3 uses 2.3, 3.2; ContinuousRankLatticesAndFiltrations §§1.3, 3.1 and 5.1.

## Layer 4: Convolution as a meet of joins

### 4.1 The square defect

Let x, y, z ∈ 𝔉(L), with square defect Q(x, y; z) and triangle defect T = T_(x,y,z). The triangle inequality for rd (ContinuousRankLatticesAndFiltrations §1.2(b)) gives T ≥ 0.

- (a) T is integrable on ℝ², and Q(x, y; z) = ∫_(ℝ²) T(a, b) d(a, b). In particular Q(x, y; z) ≥ 0.
- (b) Q(x, y; z) = ‖x‖² + ‖y‖² − ‖z‖² − d(x, y)² + d(z, x)² + d(z, y)².
- (c) For real t, Q(shift_t x, y; z) = Q(x, y; z) + 2t·(m(x) + m(y) − m(z)) + t²·val(⊤).

Lean: `integrable_and_integral_triangleDefect`, which states (a) with Q written as in (b).

Route:

- (b) M(u, v) = (‖u‖² + ‖v‖² − d(u, v)²)/2 and M(u, u) = ‖u‖², by ContinuousRankLatticesAndFiltrations §5.1(c).
- (a) Write o = const_0. For all a, b, T(a, b)/2 = G_(x,o)(a, b) + G_(o,y)(a, b) − G_(x,y)(a, b) + G_(z,x)(a + b, a) + G_(z,y)(a + b, b) − G_(z,o)(a + b, b). Both sides are combinations of the values of val at x_a, y_b, z_(a+b) and at their pairwise meets, since the values of o are ⊤ and ⊥. Expand each rank distance as rd(u, v) = val(u) + val(v) − 2val(u ⊓ v) (ContinuousRankLatticesAndFiltrationsPartIII §2.2(a)) and compare, case by case, according to the signs of a and b and the order of a and b. The shears (a, b) ↦ (a + b, a) and (a, b) ↦ (a + b, b) preserve Lebesgue measure on ℝ² (Mathlib `MeasureTheory.measurePreserving_prod_add`, `MeasureTheory.measurePreserving_add_prod` and `MeasureTheory.Measure.measurePreserving_swap`). So each of the six terms is integrable, with integral half a squared distance by 1.4(a), and the sum is (b).
- (c) shift_t x is the reparametrisation of x by s ↦ s + t (ContinuousRankLatticesAndFiltrations §3.3(b)), so ν_(shift_t x, y) is the image of ν_(x,y) under (s, s′) ↦ (s + t, s′) (ContinuousRankLatticesAndFiltrations §4.4). With the marginals and total mass of ContinuousRankLatticesAndFiltrations §4.3(a), M(shift_t x, y) = M(x, y) + t·m(y), M(z, shift_t x) = M(z, x) + t·m(z) and M(shift_t x, shift_t x) = M(x, x) + 2t·m(x) + t²·val(⊤).

*Needs:* 1.4; ContinuousRankLatticesAndFiltrations §§1.2, 3.3, 4.3, 4.4 and 5.1; ContinuousRankLatticesAndFiltrationsPartIII §2.2; Mathlib `MeasureTheory.measurePreserving_prod_add`, `MeasureTheory.measurePreserving_add_prod`, `MeasureTheory.Measure.measurePreserving_swap`, `MeasureTheory.integral_prod`.

**Checks.**

- *Measure algebra.* For the filtrations of square-integrable X, Y, Z, Q(x, y; z) = E[(X + Y − Z)²], and T(a, b) = 2P(X ≥ a, Y ≥ b, Z < a + b) + 2P(X < a, Y < b, Z ≥ a + b). For each outcome the set of (a, b) counted is a triangle of area (X + Y − Z)²/2.
- *Weighted subsets.* In the subsets of α = {1, 2, 3} with w = (1, 2, 3), the families a ↦ {i : a ≤ X_i} for X = (1, 0, −1), Y = (0, 1, 1) and Z = (1, 1, 1) have Q = Σ_i w_i·(X_i + Y_i − Z_i)² = 3·(−1)² = 3, and the integral of T over the plane is 3.
- *A pointwise inclusion does not make T vanish.* In the subspaces of K² with the dimension, the values x_a = ℓ₁, y_b = ℓ₂ and z_(a+b) = ℓ₃, for three distinct lines ℓ₁, ℓ₂ and ℓ₃, satisfy x_a ⊓ y_b ≤ z_(a+b) ≤ x_a ⊔ y_b, but T(a, b) = 2 + 2 − 2 = 2. This is why 4.2 proves a stronger inclusion.

(LSABC26, RealFiltration/Metric.lean: RealFiltration.normSqAddSub, RealFiltration.tripleGap, RealFiltration.tripleGap_eq, RealFiltration.integrable_and_integral_tripleGap and RealFiltration.normSqAddSub_nonneg; RealFiltration/Sum.lean, RealFiltration.normSqAddSub_shift.)

### 4.2 The meet-of-joins formula

For x, y ∈ 𝔉(L) and every real c,

    (x ∗ y)_c = ⨅_(a∈ℝ) (x_a ⊔ y_(c−a)).

Moreover (x_a ⊔ (x ∗ y)_(a+b)) ⊓ y_b ≤ (x ∗ y)_(a+b) ≤ x_a ⊔ y_b for all a, b. So the triangle defect of 4.1 vanishes identically at z = x ∗ y, and Q(x, y; x ∗ y) = 0, as also follows from ContinuousRankLatticesAndFiltrations §7.2(c). Lean: `supConv_eq_iInf_sup` for the formula, and `rankDist_add_rankDist_supConv` for the vanishing of the triangle defect.

Route. Write s_c = ⨅_a (x_a ⊔ y_(c−a)).

- *s is an L² filtration.* s is decreasing. It is left-continuous: for every a, ⨅_(c′<c) (x_a ⊔ y_(c′−a)) = x_a ⊔ ⨅_(c′<c) y_(c′−a) = x_a ⊔ y_(c−a), by the distributive law over codirected meets (ContinuousRankLatticesAndFiltrations §1.3(d)) and condition (2) for y; take the meet over a. Also x_(c/2) ⊓ y_(c/2) ≤ s_c ≤ x_(c/2) ⊔ y_(c/2): the upper bound is the term a = c/2, and for the lower one x_(c/2) ≤ x_a when a ≤ c/2, while y_(c/2) ≤ y_(c−a) when a > c/2. Here x_(c/2) and y_(c/2) are the values at c of the dilations 2·x and 2·y, which lie in 𝔉(L) (ContinuousRankLatticesAndFiltrations §3.3). So s ∈ 𝔉(L) by 1.2(a), (b).
- *The strong inclusion.* Let a, b and t be real. If t ≤ a, then x_a ≤ x_t and s_(a+b) ≤ x_t ⊔ y_(a+b−t), so (x_a ⊔ s_(a+b)) ⊓ y_b ≤ x_t ⊔ y_(a+b−t). If t > a, then y_b ≤ y_(a+b−t), with the same conclusion. The meet over t gives (x_a ⊔ s_(a+b)) ⊓ y_b ≤ s_(a+b), and s_(a+b) ≤ x_a ⊔ y_b is the term t = a. By ContinuousRankLatticesAndFiltrationsPartIII §2.2(c), T_(x,y,s) vanishes, and Q(x, y; s) = 0 by 4.1(a).
- *Equal means.* shift_t x ∈ 𝔉(L) (ContinuousRankLatticesAndFiltrations §3.2). By 4.1(a), (c), 0 ≤ Q(shift_t x, y; s) = 2t·(m(x) + m(y) − m(s)) + t²·val(⊤) for every real t. So m(s) = m(x) + m(y), which is m(x ∗ y) by ContinuousRankLatticesAndFiltrations §7.2(b).
- *Comparison.* Each term x_b ⊓ y_(c′−b) of the formula of ContinuousRankLatticesAndFiltrations §7.1 lies below x_a ⊔ y_(c′−a) for every a: if a ≤ b, x_b ≤ x_a, and if a > b, y_(c′−b) ≤ y_(c′−a). So ⨆_b (x_b ⊓ y_(c′−b)) ≤ s_(c′), and (x ∗ y)_c ≤ ⨅_(c′<c) s_(c′) = s_c by left-continuity of s. A comparable pair with equal means coincides (ContinuousRankLatticesAndFiltrations §8.1(d)), so x ∗ y = s.

*Needs:* 1.2, 4.1; ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 3.2, 3.3, 7.1, 7.2 and 8.1; ContinuousRankLatticesAndFiltrationsPartIII §2.2.

**Checks.**

- *Two lines.* In K² with normalised dimension, let x = 1_(ℓ₁) and y = 1_(ℓ₂). For c ≤ 1 every join x_a ⊔ y_(c−a) is K². For c > 1 the join is ℓ₁ at every a with 0 < a < min(1, c − 1), and ℓ₂ at every a with max(1, c − 1) < a < c; their meet is 0. So x ∗ y = const_1, as ContinuousRankLatticesAndFiltrations §7.1, Checks, finds from the other formula.
- *Weighted subsets.* For the families of X and Y, the meet over a of {i : a ≤ X_i} ∪ {i : c − a ≤ Y_i} is {i : c ≤ X_i + Y_i}, so the convolution is the family of X + Y.
- *No regularisation.* In the measure algebra of Lebesgue measure on [0, 1], let X be uniform and Y = −X. At c = 0 every join [X ≥ a] ⊔ [−X ≥ −a] is ⊤, so the formula gives (x ∗ y)_0 = ⊤ at once. The inner joins ⨆_b (x_b ⊓ y_(−b)) of the formula of ContinuousRankLatticesAndFiltrations §7.1 are ⊥ there, and that formula needs its left regularisation (ContinuousRankLatticesAndFiltrations §7.1, Checks).
- *One line twice.* For x = y = 1_ℓ the meet of joins is K² for c ≤ 0, ℓ for 0 < c ≤ 2, attained at a = c/2, and 0 for c > 2. So 1_ℓ ∗ 1_ℓ = 2·1_ℓ, and not the levelwise join 1_ℓ.

(LSABC26, RealFiltration/Sum.lean: the ConeAdd instance, which defines the sum as the meet of joins and proves its left-continuity and the bounds through 2·x and 2·y; RealFiltration.sup_inf_le_iInf_sup, RealFiltration.iInf_sup_mem_uIcc, RealFiltration.normSqAddSub_coneAdd and RealFiltration.mean_coneAdd. The identification with the convolution of ContinuousRankLatticesAndFiltrations §7.1 is this roadmap's.) Classical comparison: for a bounded modular lattice of finite length, the sum of two ℝ-filtrations is defined by the join of meets (f + g)_c = ⨆_(a+b=c) (f_a ⊓ g_b), which needs no left regularisation there, and it is not associative (Cor18, 2.2.3 and 2.2.9).

### 4.3 Extremal properties and join-preserving maps

Let x, y ∈ 𝔉(L).

- (a) *The two inclusions.* x_a ⊓ y_b ≤ (x ∗ y)_(a+b) ≤ x_a ⊔ y_b for all real a, b.
- (b) *Least and greatest.* x ∗ y is the least z : ℝ → L with z_c = ⨅_(c′<c) z_(c′) for every c and x_a ⊓ y_b ≤ z_(a+b) for all a, b. It is the greatest z : ℝ → L with z_(a+b) ≤ x_a ⊔ y_b for all a, b. So x ∗ y is the only family z with z_c = ⨅_(c′<c) z_(c′) for every c that satisfies both inclusions, in particular the only such L² filtration.
- (c) If x_a ≤ J, y_b ≤ J and a + b ≤ c, then (x ∗ y)_c ≤ J.
- (d) *Join-preserving maps.* Let L′ be a continuous rank lattice and f : L → L′ with f(S ⊔ T) = f(S) ⊔ f(T) for all S, T. If u, v ∈ 𝔉(L′) satisfy f(x_a) ≤ u_a and f(y_a) ≤ v_a for every a, then f((x ∗ y)_c) ≤ (u ∗ v)_c for every c.

Route:

- (a) The upper inclusion is the term a of 4.2. For the lower one, for c′ < a + b the term x_a ⊓ y_(c′−a) of the formula of ContinuousRankLatticesAndFiltrations §7.1 lies above x_a ⊓ y_b.
- (b) Least: each term x_b ⊓ y_(c′−b) of the formula of ContinuousRankLatticesAndFiltrations §7.1 lies below z_(c′), so (x ∗ y)_c ≤ ⨅_(c′<c) z_(c′) = z_c. x ∗ y itself qualifies, by (a) and condition (2) of ContinuousRankLatticesAndFiltrations §3.1. Greatest: z_c ≤ x_a ⊔ y_(c−a) for every a, so z_c ≤ (x ∗ y)_c by 4.2.
- (c) (x ∗ y)_c ≤ (x ∗ y)_(a+b) ≤ x_a ⊔ y_b ≤ J.
- (d) f is monotone, so f((x ∗ y)_c) ≤ f(x_a ⊔ y_(c−a)) = f(x_a) ⊔ f(y_(c−a)) ≤ u_a ⊔ v_(c−a) for every a. Take the meet over a, and apply 4.2 in L′.

*Needs:* 4.2; ContinuousRankLatticesAndFiltrations §§3.1 and 7.1.

**Checks.**

- *Monotonicity.* For f the identity, (d) says that x ≤ u and y ≤ v imply x ∗ y ≤ u ∗ v, which is ContinuousRankLatticesAndFiltrations §7.2(e).
- *Joins must be preserved in (d).* On the subspaces of K² with normalised dimension, let f send every line to ℓ₁ and fix 0 and K². It is monotone and preserves val, but for two distinct lines ℓ₂ and ℓ₃, f(ℓ₂ ⊔ ℓ₃) = K² ≠ ℓ₁ = f(ℓ₂) ⊔ f(ℓ₃). For x = 1_(ℓ₂), y = 1_(ℓ₃) and u = v = 1_(ℓ₁) all the hypotheses of (d) other than the preservation of joins hold, with f(x_a) = u_a and f(y_a) = v_a for every a; but f((x ∗ y)_1) = f(K²) = K², while (u ∗ v)_1 = (2·1_(ℓ₁))_1 = ℓ₁.
- *Each inclusion alone is not enough.* For val(⊤) > 0 and x = y = const_0, x ∗ y = const_0. The family const_1 satisfies the lower inclusion but not the upper one: its value at 1 is ⊤, while x_a ⊔ y_(1−a) = ⊥ for 0 < a < 1. The family const_(−1) satisfies the upper inclusion but not the lower one, at a = b = 0.
- *Left-continuity is needed for leastness.* In the measure algebra of Lebesgue measure on [0, 1], let X be uniform, Y = −X, and z equal to x ∗ y except at 0, where z_0 = ⊥. For a + b = 0, x_a ⊓ y_b is the null class [X = a] = ⊥, so z satisfies the lower inclusion, but z_0 = ⊥ lies strictly below (x ∗ y)_0 = ⊤ (4.2, Checks). The family z is not left-continuous at 0.
- *Measure algebra.* (a) says {X ≥ a} ∩ {Y ≥ b} ⊆ {X + Y ≥ a + b} ⊆ {X ≥ a} ∪ {Y ≥ b}.

(LSABC26, RealFiltration/Sum.lean: RealFiltration.step_inf_step_le_step_coneAdd, RealFiltration.step_coneAdd_le_sup, RealFiltration.step_coneAdd_le, RealFiltration.le_coneAdd, RealFiltration.coneAdd_le, RealFiltration.eq_coneAdd_of_step_mem_uIcc, RealFiltration.map_step_coneAdd_le and RealFiltration.coneAdd_mono. There leastness is proved among L² filtrations by a comparison of means; the route above needs only left-continuity.)

### Examples

Sums of random variables, with the square defect E[(X + Y − Z)²]; weighted subsets, where convolution adds coordinates; the two-line configuration of K², whose convolution is const_1; X and −X, where the meet of joins needs no regularisation; a val-preserving map of the subspaces of K² that does not preserve joins.

### Dependencies

4.1 uses 1.4; ContinuousRankLatticesAndFiltrations §§1.2, 3.3, 4.3, 4.4 and 5.1; ContinuousRankLatticesAndFiltrationsPartIII §2.2. 4.2 uses 1.2, 4.1; ContinuousRankLatticesAndFiltrations §§1.3, 3.1, 3.2, 3.3, 7.1, 7.2 and 8.1; ContinuousRankLatticesAndFiltrationsPartIII §2.2. 4.3 uses 4.2; ContinuousRankLatticesAndFiltrations §§3.1 and 7.1.

## Layer 5: Integrated degrees of arbitrary functions

Throughout, deg : L → ℝ is any function with deg(⊥) = 0, and ID_deg is the integrated degree ID_deg(z) = ∫_(a>0) deg(z_a) da + ∫_(a≤0) (deg(z_a) − deg(⊤)) da, taken when both integrals converge. It is defined in the opening text of ContinuousRankLatticesAndFiltrations Layer 8 and enters that roadmap's statements first in ContinuousRankLatticesAndFiltrations §8.1, which is the section cited for it below. Every function χ : L → ℝ gives the degree χ − χ(⊥), and ID_(χ−χ(⊥))(z) is the step integral ∫ (χ(z_a) − χ((const_0)_a)) da of χ along z, its Choquet integral, whenever that integral over ℝ converges. The normalisation deg(⊥) = 0 is what makes ∫_(a>0) deg(z_a) da converge for finite-step z (ContinuousRankLatticesAndFiltrations §8.2, Checks). The degree val gives m, and S ↦ M(1_S, y) gives M(·, y) (ContinuousRankLatticesAndFiltrations §8.1(b)).

### 5.1 Finite-step filtrations, maps, scalars, dilations and shifts

- (a) *Finite-step filtrations.* Let x be a finite-step filtration with levels β₁ < ⋯ < β_p and values ⊤ = S₁ ≥ S₂ ≥ ⋯ ≥ S_p, as in ContinuousRankLatticesAndFiltrations §3.2. Then ID_deg(x) converges for every deg, and ID_deg(x) = β₁·deg(⊤) + Σ_(i=2)^p (β_i − β_(i−1))·deg(S_i). In particular ID_deg(const_c) = c·deg(⊤), ID_deg(1_S) = deg(S) and ID_deg(const_0) = 0.
- (b) *Maps.* Let f : L → L′ be a map of continuous rank lattices with f(⊤) = ⊤ and f(⊥) = ⊥, and deg′ : L′ → ℝ with deg′(⊥) = 0. For every z : ℝ → L the integrals defining ID_(deg′)(f∘z) and ID_(deg′∘f)(z) are the same. So one converges exactly when the other does, and then they are equal. For f as in ContinuousRankLatticesAndFiltrations §3.4, f∘x ∈ 𝔉(L′) for every x ∈ 𝔉(L).
- (c) *Scalars and dilations.* Let x ∈ 𝔉(L), c ≠ 0 and t > 0 be real. ID_(c·deg)(x) and ID_deg(t·x) each converge exactly when ID_deg(x) does, and then ID_(c·deg)(x) = c·ID_deg(x) and ID_deg(t·x) = t·ID_deg(x). Also ID_deg(0·x) = 0.
- (d) *Shifts.* If ID_deg(x) converges, then so does ID_deg(shift_c x) for every real c, and ID_deg(shift_c x) = ID_deg(x) + c·deg(⊤).

Route:

- (a) x_a = ⊤ for a ≤ β₁ and x_a = ⊥ for a > β_p, so both integrands vanish outside a bounded interval and take finitely many values on intervals. The two integrands together are a ↦ deg(x_a) − [a ≤ 0]·deg(⊤). Split at the levels: the parts where x_a = ⊤ contribute β₁·deg(⊤), with sign, and the part where x_a = S_i contributes (β_i − β_(i−1))·deg(S_i).
- (b) deg′(f(⊤)) = deg′(⊤) and (deg′∘f)(⊥) = 0, so the integrands agree.
- (c) Linearity of the integral. For t > 0, (t·x)_a = x_(a/t) (ContinuousRankLatticesAndFiltrations §3.3(b)), and the substitution a = tb maps each half-line to itself (Mathlib `MeasureTheory.integral_comp_mul_left_Ioi`, and `integral_comp_neg_Iic` to reflect (−∞, 0]). 0·x = const_0, and ID_deg(const_0) = 0 by (a).
- (d) shift_c(x)_a = x_(a−c); substitute b = a − c in each integral. For c > 0 the integrand of the second integral on (−c, 0] becomes part of the first, with the difference deg(⊤) on an interval of length c; c < 0 is symmetric.

*Needs:* ContinuousRankLatticesAndFiltrations §§3.2, 3.3, 3.4 and 8.1; Mathlib `MeasureTheory.integral_comp_mul_left_Ioi`, `integral_comp_neg_Iic`.

**Checks.**

- *A flag in 𝔽₂².* With val the dimension, the filtration equal to 𝔽₂² for a ≤ 1, to a line for 1 < a ≤ 4 and to 0 after has ID_val = 1·2 + 3·1 = 5, its first moment: its rank measure has mass 1 at 1 and at 4.
- *A negative level and a non-monotone degree.* On the subspaces of K², let deg(K²) = 1, deg(ℓ) = 2 for a line ℓ, and x equal to K² for a ≤ −1, to ℓ for −1 < a ≤ 1 and to 0 after. Then (a) gives −1·1 + 2·2 = 3. Directly, ∫_(0<a≤1) deg(ℓ) da = 2 and ∫_(−1<a≤0) (deg(ℓ) − deg(K²)) da = 1.
- *f(⊤) = ⊤ is needed in (b).* Let f be the inclusion of the chain [0, 1] into the chain [0, 2], both with val and deg the identity, and x = const_1. Then ID_(deg∘f)(x) = 1. But f∘x has the value 1 on (−∞, 1], and the integral of deg(f(x_a)) − deg(2) = −1 over a ≤ 0 diverges.
- *Shifts and one-step filtrations.* By (d), ID_deg(shift_c 1_S) = deg(S) + c·deg(⊤). By (a) for the levels c < c + 1 it is c·deg(⊤) + 1·deg(S), the same.

(LSABC26, RealFiltration/Basic.lean: RealFiltration.lovasz, RealFiltration.lovasz_indicator, RealFiltration.lovasz_zero, RealFiltration.lovasz_mapLipschitz, RealFiltration.lovasz_shift, RealFiltration.lovasz_smul and RealFiltration.mean_const; RealFiltration/Lovasz.lean, RealFiltration.lovasz_const_mul. There the step integral is one integral over ℝ, with value 0 when it diverges, and maps are monotone 1-Lipschitz maps preserving ⊤ and ⊥.) Classical comparison: for a bounded modular lattice of finite length, the formula of (a) is the extension to ℝ-filtrations of a function deg with deg(⊥) = 0 (Cor18, 2.2.10, the proof of Lemma 3).

### 5.2 Convergence and dependence on the degree

- (a) *Lipschitz degrees.* If deg is K-Lipschitz for rd, then ID_deg(x) converges for every x ∈ 𝔉(L), and abs(ID_deg(x) − ID_deg(y)) ≤ K·∫ rd(x_a, y_a) da ≤ K·val(⊤)^(1/2)·d(x, y) for x, y ∈ 𝔉(L).
- (b) *Additivity and comparison.* Let ID_deg(x) and ID_(deg′)(x) converge. Then ID_(deg+deg′)(x) = ID_deg(x) + ID_(deg′)(x). If moreover deg(⊤) = deg′(⊤) and deg(x_a) ≤ deg′(x_a) for every a, then ID_deg(x) ≤ ID_(deg′)(x).
- (c) *Finite-step filtrations.* For finite-step x, deg ↦ ID_deg(x) is a linear form on the functions vanishing at ⊥. It depends only on the values of deg at the values of x, and it is continuous for pointwise convergence.

Route:

- (a) 1.3(a) with y = const_0: a ↦ deg(x_a) − deg((const_0)_a) is integrable on ℝ, and on a > 0 and on a ≤ 0 it is the integrand of ID_deg(x). Then ID_deg(x) − ID_deg(y) = ∫ (deg(x_a) − deg(y_a)) da, and 1.3(a) bounds it.
- (b) Linearity and monotonicity of the integral; the terms deg(⊤) = deg′(⊤) cancel.
- (c) By 5.1(a), ID_deg(x) is a fixed linear combination of deg(⊤) and the deg(S_i).

*Needs:* 1.3, 5.1; ContinuousRankLatticesAndFiltrations §8.1.

**Checks.**

- *Mean and mixed moments.* deg = val is 1-Lipschitz (ContinuousRankLatticesAndFiltrationsPartIII §2.2(f)), so (a) makes m Lipschitz with constant val(⊤)^(1/2). For S ∈ L, deg = val(S ⊓ ·) is 1-Lipschitz too, and ID_deg(x) = M(1_S, x) (ContinuousRankLatticesAndFiltrations §8.1(b)).
- *Agreement at ⊤ is needed in (b).* Let val(⊤) > 0, so that ⊤ ≠ ⊥. Let deg = 0 and deg′ = 1 on L ∖ {⊥}, with deg′(⊥) = 0, so deg ≤ deg′ and deg(⊤) = 0 ≠ 1 = deg′(⊤). For x = const_(−1), ID_deg(x) = 0 but ID_(deg′)(x) = −1, the integral of deg′(⊥) − deg′(⊤) = −1 over (−1, 0]. When ⊤ = ⊥, deg′ = deg = 0 and both sides are 0.
- *Continuity needs finitely many values.* In the measure algebra of Lebesgue measure on [0, 1], let x be the filtration of the uniform variable X, whose value at a ∈ (0, 1] is the class of [a, 1]. Let deg_n be n at the classes x_a with 0 < a < 1/n and 0 elsewhere. Then deg_n → 0 pointwise, while ID_(deg_n)(x) = n·(1/n) = 1 for every n.

(LSABC26, RealFiltration/Basic.lean, RealFiltration.integrable_sub_of_lipschitzWith; RealFiltration/Lovasz.lean: RealFiltration.IsFinite.integrable_sub, RealFiltration.IsFinite.lovasz_sum, RealFiltration.IsFinite.lovasz_add, RealFiltration.IsFinite.lovasz_mono and RealFiltration.IsFinite.continuous_lovasz; RealFiltration/Metric.lean, RealFiltration.continuous_mean. There additivity and comparison are stated for finite filtrations, and continuity in x for the mean only.)

### 5.3 The subsets of a finite set and the Lovász extension

Let α be a finite set, w : α → (0, ∞), and L the lattice of subsets of α with val(A) = Σ_(i∈A) w_i. It is a continuous rank lattice of total rank Σ_i w_i: val is modular and strictly increasing with val(∅) = 0, and monotone sequences of subsets are eventually constant. Up to identifying a set with its class, it is the measure algebra of ContinuousRankLatticesAndFiltrations §1.4(b) for the measure Σ_i w_i·δ_i, in which only the empty set is null. For X : α → ℝ, write x^X for the family a ↦ {i : a ≤ X_i}.

- (a) X ↦ x^X is a bijection from the functions α → ℝ onto 𝔉(L). Under it:
  - the levelwise order is the coordinatewise order, and x^(min(X,Y)), x^(max(X,Y)) are the levelwise meet and join;
  - x^X ∗ x^Y = x^(X+Y), x^(X+c) = shift_c(x^X) for real c, x^(tX) = t·x^X for t ≥ 0, and x^X = 1_S when X is the indicator function of S ⊆ α;
  - ν_(x^X, x^Y) = Σ_i w_i·δ_(X_i, Y_i), so that d(x^X, x^Y)² = Σ_i w_i·(X_i − Y_i)², M(x^X, x^Y) = Σ_i w_i·X_i·Y_i and m(x^X) = Σ_i w_i·X_i.
- (b) For every function χ on the subsets of α, ID_(χ−χ(∅))(x^X) is the Lovász extension of χ at X (MatroidOptimization §4.2), the sum over the values t of X of t·(χ({i : t ≤ X_i}) − χ({i : t < X_i})).

Lean: `isSquareIntegrableFiltration_iff_existsUnique_eq_setOf_le` for the bijection of (a), and `degreeIntegral_sub_eq_lovaszExtension` for (b). Neither needs the weights to be positive. The bijection holds for every w : α → ℝ: the converse in the route of (a) uses only conditions (1)–(4), which do not involve val, and for x^X the function a·val(x^X_a) vanishes for a above the greatest value of X, a·(val(⊤) − val(x^X_a)) vanishes for a at most its least value, and both are bounded in between, so the integrability conditions hold whatever w is. Positivity is what makes L a continuous rank lattice, which the rest of (a) uses. (b) holds for every X : α → ℝ, the integrated degree not involving val.

Route:

- (a) x^X is decreasing and left-continuous, with finitely many values, α below the least value of X and ∅ above the greatest. So it is a finite-step filtration (ContinuousRankLatticesAndFiltrations §3.2). Conversely, let x ∈ 𝔉(L) and i ∈ α. The set {a : i ∈ x_a} is a down-set, nonempty by condition (3) of ContinuousRankLatticesAndFiltrations §3.1, bounded above by condition (4), and it contains its supremum X_i by condition (2). So x = x^X. The identities are computations of the sets {i : a ≤ X_i}. For ∗, the meet over a of {i : a ≤ X_i} ∪ {i : c − a ≤ Y_i} is {i : c ≤ X_i + Y_i}; apply 4.2. For ν, val({X ≥ a} ∩ {Y ≥ b}) is the sum of the w_i over the i with X_i ≥ a and Y_i ≥ b; apply the uniqueness of ContinuousRankLatticesAndFiltrations §4.2, then ContinuousRankLatticesAndFiltrations §5.1(b).
- (b) x^X is finite-step, with levels the values t_m < ⋯ < t₁ of X and values U_j = {i : t_j ≤ X_i}. By 5.1(a) for deg = χ − χ(∅), ID_deg(x^X) = t_m·deg(α) + Σ_(j<m) (t_j − t_(j+1))·deg(U_j). Summation by parts turns this into the sum of MatroidOptimization §4.2, as {i : t_j < X_i} = U_(j−1) with U_0 = ∅.

*Needs:* 4.2, 5.1; ContinuousRankLatticesAndFiltrations §§1.1, 1.4, 3.1, 3.2, 3.3, 4.2, 4.3, 5.1 and 7.1; MatroidOptimization §4.2.

**Checks.**

- *The first Check of MatroidOptimization §4.2.* On α = {1, 2} with χ(∅) = χ({1, 2}) = 0 and χ({1}) = χ({2}) = 1, ID_(χ−χ(∅))(x^X) is 2, 0 and 4 at X = (2, 0), (1, 1) and (−1, 3), for any weights. At X = (−1, 3), x^X is α for a ≤ −1, {2} for −1 < a ≤ 3 and ∅ after, and the integrated degree is 3·χ({2}) + 1·(χ({2}) − χ(α)) = 4.
- *A modular degree.* For χ = val, ID_val(x^X) = Σ_i w_i·X_i = m(x^X), and the Lovász extension of the additive function A ↦ Σ_(i∈A) w_i at X is Σ_i w_i·X_i.
- *The normalisation by χ(∅) is needed.* For the constant function 1, the Lovász extension is 0, and so is ID_(1−1) = ID_0. The integral ∫_(a>0) 1 da in ID_1 itself diverges.
- *Distances.* For w = (1, 2), X = (0, 1) and Y = (2, 0), d(x^X, x^Y)² = 1·4 + 2·1 = 6.
- *Consistency with MatroidOptimization §4.2.* Its rules for indicators, for X + c, for tX with t ≥ 0 and for the dependence on χ are 5.1(a), (d), (c) and 5.2(b), (c), carried over by (a).

(LSABC26, RealFiltration/Basic.lean, RealFiltration.lovasz, whose docstring calls the step integral the Lovász extension or Choquet integral. The statement and route of (b) are this roadmap's.) Classical comparison: for a finite Boolean lattice, the bijection between ℝ-filtrations and real functions on its atoms, compatible with dilations and sums, which is (a) when the atoms are the singletons of α (Cor18, 2.2.4).

### Examples

The flag of 𝔽₂² with first moment 5; a degree on the subspaces of K² that is not monotone; the inclusion of [0, 1] into [0, 2]; the mean and the mixed moments as integrated degrees of Lipschitz degrees; the subsets of {1, 2} with the function that is 1 on singletons; the uniform variable with spiking degrees.

### Dependencies

5.1 uses ContinuousRankLatticesAndFiltrations §§3.2, 3.3, 3.4 and 8.1. 5.2 uses 1.3, 5.1; ContinuousRankLatticesAndFiltrations §8.1. 5.3 uses 4.2, 5.1; ContinuousRankLatticesAndFiltrations §§1.1, 1.4, 3.1, 3.2, 3.3, 4.2, 4.3, 5.1 and 7.1; MatroidOptimization §4.2.

## Downstream consumers

In the source development, the filtrations of a module with a real rank are L² filtrations of its lattice of subspaces, and the steps of its outline from the Gaussian model to the Witt vanishing theorem compute with them as with square-integrable random variables (LSABC26, src/New/Foundations/RankModule/Filtration.lean). A roadmap stating those steps would cite 2.3 for the sorting inequality and, through 2.3(e), for the closure of 𝔉(L) under levelwise meets and joins, 3.1 and 3.3 for limits, and 4.2 and 4.3 for convolution.

## Scope and ownership

This roadmap owns:

- decreasing families of a continuous rank lattice: their one-sided limits, measurability and closed conditions; the description of L² filtrations through tails, with the integrability criteria; integrable differences along filtrations and the Markov inequality; the distance as an integral of level gaps, with the truncation formula;
- shift lattices: their L² points and shifted relative ranks, the distance of L² points as a metric, the closure of the L² points under meets and joins and the bound of rd by rank^(1/2)·d, and the shift lattice of decreasing families of L whose L² points are the L² filtrations;
- the sorting inequality of exponent 2: its consequences in a lattice with a pseudometric, the inequality for the L² points of every shift lattice, and for L² filtrations with levelwise meets and joins;
- dominated convergence of L² filtrations, and monotone convergence of the L² points of a shift lattice and of L² filtrations;
- the square defect and its integral over the plane, the meet-of-joins formula for convolution, its extremal properties and its behaviour under join-preserving maps;
- integrated degrees of arbitrary functions: the finite-step formula, maps, scalars, dilations and shifts, convergence for Lipschitz degrees, additivity and comparison, and the identification with the Lovász extension on the subsets of a finite set.

2.2 and 3.2 concern shift lattices. This roadmap states the notions of shift lattices that it uses: shift lattices, L² points, shifted relative ranks and the distance of L² points are defined in 2.2(a), (b), (c) and (e), with the facts about them that 2.2 and 3.2 need in 2.2(a)–(f), and the description of 𝔉(L) as the set of L² points of a shift lattice, which 2.3 and 3.3 apply, is 2.3(d), (e). 2.3 and 3.3 are the filtration cases of 2.2 and 3.2.

Stated elsewhere and not restated here, whether the sections above use it or it neighbours them:

- ContinuousRankLatticesAndFiltrations: continuous rank lattices, the rank distance and completeness (§§1.1–1.3); L² filtrations, constants, one-step and finite-step filtrations, shifts, dilations, truncations and images (§§3.1–3.4); joint rank measures and moments (§§4.2–4.4); the distance, the levelwise bound and the metric (§§5.1–5.3); completeness and closed conditions (§§6.2, 6.3); convolution with its measure and its laws, among them additivity of m and monotonicity (§§7.1, 7.2); integrated degrees, the layer-cake identities m = ID_val and M(z, x) = ID_deg(z) for deg(S) = M(1_S, x), and the rigidity of comparable filtrations with equal means (Layer 8, §8.1). The restriction of a filtration below an element is its interval filtration with b = ⊥ (ContinuousRankLatticesAndFiltrations §3.4). The staircase identity of ContinuousRankLatticesAndFiltrations §2.1 equates a join of meets with a meet of joins for two finite chains. The meet-of-joins formula of 4.2 above is the corresponding statement for L² filtrations, proved by another route.
- ContinuousRankLatticesAndFiltrationsPartIII: the sorting inequality and its contraction bounds (§1.1), completeness from monotone Cauchy sequences (§1.2), the rules of relative rank (§2.1), the rank pseudometric (§2.2) and subadditivity (§2.3). The bound d(x ⊓ y, y) ≤ d(x, x ⊔ y) is its §1.1(a).
- MatroidOptimization: the Lovász extension of a set function and its rules (§4.2).
- Mathlib: monotone functions and their discontinuities, strong measurability, Tonelli's and Fubini's theorems, measure-preserving shears of ℝ², Fatou's lemma and dominated convergence.

The companion Lean file restates, with identical bodies, the definitions it needs from ContinuousRankLatticesAndFiltrations and MatroidOptimization, and none of their theorems. It defines const_c as `constFiltration`, and shift lattices, L² points and their distance as in 2.2(a), (b) and (e).

Related statements elsewhere:

- The cone of L² filtrations, with x ∗ y as its sum and M as its pairing, the inequality M(z, x) + M(z, y) ≤ M(z, x ∗ y) for all filtrations, the functional calculus with the convergence of truncations, and the contraction of distances by maps of lattices are not targets here; the convergence of truncations appears above only as a Check of 3.1, an instance of 3.1. 4.2 identifies the meet of joins without the cone, through the square defect and the means.
- The CAT(0) geometry of 𝔉(L), ultralimits, opposite filtrations and the canonical filtration of a supermodular degree are not part of this roadmap.
- Particular filtrations, such as the canonical filtration of a Hermitian vector bundle or Harder–Narasimhan filtrations, belong to their own roadmaps.
- Filtrations with integer jumps, and the division of the rank by an integer, which the source treats in further files, are not part of this roadmap.

## Exact supplier contracts

### From Mathlib

- `Topology/Order/Monotone.lean`: `Antitone.countable_not_continuousAt`, used in 1.1.
- `MeasureTheory/Function/StronglyMeasurable/Basic.lean`: `MeasureTheory.StronglyMeasurable.of_countable_not_continuousAt`, for a function continuous outside a countable set, from a space with a second-countable topology into a pseudometrisable one; used in 1.1.
- `MeasureTheory/Measure/OpenPos.lean`: `MeasureTheory.Measure.dense_of_ae`, used in 1.1.
- `MeasureTheory/Constructions/BorelSpace/Order.lean`: `Antitone.measurable`, used in 1.2, 2.2 and 2.3.
- `MeasureTheory/Function/L1Space/Integrable.lean`: `MeasureTheory.Integrable.mono'`, used in 1.2, 2.2 and 2.3.
- `MeasureTheory/Measure/Prod.lean`: `MeasureTheory.lintegral_prod`, used in 1.4 and 2.3; `MeasureTheory.Measure.measurePreserving_swap`, used in 4.1.
- `MeasureTheory/Integral/Prod.lean`: `MeasureTheory.integral_prod`, used in 1.4 and 4.1.
- `MeasureTheory/Group/Prod.lean`: `MeasureTheory.measurePreserving_prod_add`, the shear (a, b) ↦ (a, a + b), and `MeasureTheory.measurePreserving_add_prod`, the shear (a, b) ↦ (a + b, b), for a left- and right-invariant measure such as Lebesgue measure on ℝ; used in 4.1.
- `MeasureTheory/Integral/DominatedConvergence.lean`: `MeasureTheory.tendsto_integral_of_dominated_convergence`, used in 2.3, 3.1 and 3.2.
- `MeasureTheory/Integral/Lebesgue/Add.lean`: `MeasureTheory.lintegral_liminf_le`, used in 2.3 and 3.2.
- `MeasureTheory/Integral/IntegralEqImproper.lean`: `MeasureTheory.integral_comp_mul_left_Ioi`, used in 2.2 and 5.1, and `MeasureTheory.integrableOn_Ioi_comp_mul_left_iff`, used in 2.2; `MeasureTheory/Measure/Lebesgue/Integral.lean`: `integral_comp_neg_Iic`, used in 5.1.
- `LipschitzWith`, used in 1.3 and 5.2.
- The companion Lean file states its theorems with `MeasureTheory.Integrable`, `MeasureTheory.IntegrableOn`, `MeasureTheory.integral`, `Set.indicator`, `Filter.Tendsto` and `IsLUB`, and with Mathlib's pointwise lattice structure on functions ℝ → L.

### From Tau Ceti

No declaration is used directly. The pinned Tau Ceti has no Lovász extension, so the companion Lean file restates `lovaszExtension` from MatroidOptimization. The measure algebra of the Checks is that of ContinuousRankLatticesAndFiltrations §1.4(b), built there on Tau Ceti's sets of finite measure.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations

- §1.1: real-valued and continuous rank lattices, conditions (i)–(iv), strict monotonicity of val and val(⊥) = 0; used in 1.1, 1.2, 2.2, 2.3, 3.2 and 5.3.
- §1.2: the triangle inequality and monotonicity of rel, rd as a metric, and the joint continuity of ⊔ and ⊓, from which the order is closed; used in 1.1, 1.3, 1.4, 2.2, 3.1, 3.2 and 4.1.
- §1.3: least upper bounds of directed sets and greatest lower bounds of codirected sets with the values of val, the bounds of monotone sequences, the completeness of rd, the complete-lattice structure and the distributive laws over directed joins and codirected meets; used in 1.1, 1.2, 2.3, 3.2, 3.3 and 4.2.
- §1.4(b): the measure algebra of a finite measure; used in 5.3 and in Checks.
- §§3.1–3.4: L² filtrations with conditions (1)–(6), finite-step filtrations, const_c, 1_S and shifts, reparametrisations (dilations, truncations, shifts), and images under maps of controlled rank; used in 1.1, 1.2, 1.4, 2.3, 3.3, 4.1–4.3, 5.1 and 5.3.
- §§4.2–4.4: the joint rank measure with its uniqueness, its marginals and total mass, the moments m and M, and joint measures of reparametrised filtrations as image measures; used in 4.1 and 5.3.
- §5.1: the definition of d through I(x, y, r), d² = ∫ (s − t)² dν_(x,y), and d(x, y)² = M(x, x) + M(y, y) − 2M(x, y); used in 1.3, 1.4, 2.3, 3.1, 3.3, 4.1 and 5.3.
- §5.2: ∫ rd(x_a, y_a) da ≤ val(⊤)^(1/2)·d(x, y); used in 1.3. §5.3: d is a metric; used in 2.3.
- §7.1: the sup-convolution formula and x ∗ y ∈ 𝔉(L); used in 4.2, 4.3 and 5.3. §7.2(b): m(x ∗ y) = m(x) + m(y); used in 4.2.
- §8.1(d): x ≤ y and m(y) ≤ m(x) imply x = y; used in 4.2. The integrated degree ID_deg, defined in the opening text of Layer 8 and first used in §8.1(b), M(z, x) = ID_deg(z) for deg(S) = M(1_S, x); used in 5.1 and 5.2.
- The companion Lean file restates, with the bodies they have in that roadmap's Lean file, `IsRealValuedLattice`, `IsContinuousRankLattice`, `rankDist`, `relRank`, `IsSquareIntegrableFiltration`, `filtrationDist`, `supConv` and `degreeIntegral`, and writes const_c of §3.2 as the function `constFiltration`.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrationsPartIII

- §1.1: the sorting inequality of exponent p and its contraction bounds (a), (b); used in 2.1 and 2.3. §1.2 is named in a remark of 3.3.
- §2.1: (b) rel(a, b) = val(a ⊔ b) − val(b), (d) the triangle inequality for rel, (e) monotonicity of rel in each argument, (f) rel(a, b ⊓ b′) ≤ rel(a, b) + rel(a, b′) and (h) the sorting inequality for rel, for an isotone valuation; used in 1.3, 2.2 and 3.1.
- §2.2: (a) the formulas for rd, (c) the triangle equality under (a ⊔ c) ⊓ b ≤ c ≤ a ⊔ b, (g) convergence of comparable families through val; used in 1.1, 2.2, 4.1 and 4.2.
- §2.3(b): subadditivity of val when val(⊥) = 0; used in 1.2.
- §4.2(a): in a metric lattice whose metric is complete, a monotone net with val bounded converges to the least upper bound or the greatest lower bound of its terms; used in 1.1.

### From TauCetiRoadmap.MatroidOptimization

- §4.2: the Lovász extension of a set function f at w, the sum over the values t of w of t·(f{t ≤ w} − f{t < w}), with its rules; used in 5.3. The companion Lean file restates `lovaszExtension` with the body it has in that roadmap's Lean file, for set functions on the finite subsets of a finite type.

## References

- [Cor18] C. Cornut, *On Harder–Narasimhan filtrations and their compatibility with tensor products*, Confluentes Math. 10 (2018), no. 2, 3–49; arXiv 1703.08047v2, whose numbering is used. 2.2.3, 2.2.4, 2.2.9, 2.2.10 (Lemma 3), 2.3.1 and 2.3.7; comparison for 2.3, 4.2, 5.1 and 5.3.
- [LSABC26] L. Sernau (repository owner), with Claude; proof credited to L. Alpöge et al., with Claude. *abc-lean: abc, Riemann, Vojta and related theorems, in Lean 4*, a rewriting of the Lean proofs of the release of Alpöge et al., GitHub repository lsernau/abc-lean, commit 6b1a33c, 2026; machine-written and unrefereed. Files src/Lib/ValuedLattice/RealFiltration/Basic.lean, Lovasz.lean, Metric.lean and Sum.lean, with src/New/Foundations/RankModule/Filtration.lean named under the downstream consumers; its README, sections Theorems and Overview, for the abc conjecture with an explicit constant and the outline of steps named in the Summary. Locators only.
