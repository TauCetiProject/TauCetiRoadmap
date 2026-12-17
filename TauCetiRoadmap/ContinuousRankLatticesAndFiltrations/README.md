# Roadmap: continuous rank lattices and their filtrations

**Summary.** A continuous rank lattice is a lattice L with least and greatest elements and a real rank val that is modular, val(a ⊔ b) + val(a ⊓ b) = val(a) + val(b), strictly monotone, zero at the bottom, and has limits along monotone sequences on which it is bounded. Examples are the submodules of a module of finite length ranked by length, the measure algebra of a finite measure ranked by measure, and the projections of a von Neumann algebra with a faithful normal tracial state ranked by the trace. On such lattices the roadmap develops two independent theories. *Square-integrable filtrations* are decreasing, left-continuous families (x_a) indexed by ℝ that run from the top to the bottom, with a second-moment condition on a ↦ val(x_a); in the measure algebra they are the level sets {X ≥ a} of square-integrable random variables. A *submodule system* over a commutative ring R is an R-module W with, for each finite type ι, a family of distinguished submodules of W^ι closed under intersection, sum, and images and preimages under matrices over R, often with a relative size satisfying four axioms.

The headline theorems:

- *Continuous rank lattices.* If val : L → ℝ on a lattice L is modular and strictly monotone and has the monotone sequential limits, then L is a modular lattice and rd(a, b) = val(a ⊔ b) − val(a ⊓ b) is a complete metric on L. If moreover L has ⊥ and ⊤ and val(⊥) = 0, every subset of L has a join, meets distribute over directed joins, and joins over codirected meets.
- *Joint rank measures and the L² distance.* A bounded nonnegative function G on ℝ² that is 2-increasing, left-continuous in each variable and has vanishing marginal tails is ν([a, ∞) × [b, ∞)) for exactly one finite Borel measure ν on ℝ². Hence two square-integrable filtrations x, y have exactly one finite Borel measure ν_(x,y) on ℝ² with ν_(x,y)([a, ∞) × [b, ∞)) = val(x_a ⊓ y_b). The distance d(x, y) = (∫ (s − t)² dν_(x,y))^(1/2) is a complete metric on these filtrations, in which those with finitely many values are dense.
- *Convolution and superadditivity.* The sup-convolution (x ∗ y)_c = ⨅_(c′<c) ⨆_b (x_b ⊓ y_(c′−b)) of two square-integrable filtrations is again one, with rank measure the image of ν_(x,y) under (s, t) ↦ s + t. If deg is supermodular on a sublattice P with deg(⊥) = 0, and x, y have finitely many values, all in P, the integrated degree is superadditive: ID_deg(x) + ID_deg(y) ≤ ID_deg(x ∗ y). In particular the mixed moments M(z, w) = ∫ st dν_(z,w) satisfy M(z, x) + M(z, y) ≤ M(z, x ∗ y) for every square-integrable z.
- *Finite-mass submodule systems.* If the relative size is complete, strict and of finite mass, each lattice of distinguished submodules of W^ι, ranked by relative size over 0, is a continuous rank lattice of total rank card(ι)·mass. Every congruence preorder on a submodule system is the kernel of a surjective morphism onto another submodule system.

Four neighbours place the roadmap. Tau Ceti supplies the measure algebra of sets of finite measure, and lattices with an integer-valued modular rank, which are real-valued lattices. VonNeumannAlgebras supplies the projection lattices, Vigier's theorem and the traces behind the third example. CopulasAndDependenceBounds treats copulas as laws and leaves aside the function-level description that the survival-function theorem gives. ContinuousRankLatticesAndFiltrationsPartII continues the filtration strand with the CAT(0) geometry of the space of filtrations.

Below, Layer 1 treats real-valued lattices, the rank distance and the classical examples, and Layer 2 the two-chain identity for modular lattices. Layers 3–8 are the filtration strand: filtrations, the joint rank measure, the distance, completeness and density, convolution, and integrated degrees. Layers 9–13 are the submodule-system strand: submodule systems, measured and finite-mass systems, quotients, ultraproducts and completions, constructions of finite-mass systems, and the coordinate algebra. The two strands depend only on Layers 1–2, apart from one Check of 10.3, which applies 3.4 to power maps.

## Conventions

- **Lattices.** ⊔ and ⊓ are join and meet, and ⊥ and ⊤ the least and greatest elements when they exist. "Increasing" and "decreasing" are weak. A family is directed if every two members have a common upper bound in it, and codirected dually.
- **Rank quantities.** On a real-valued lattice, rel(a, b) = val(a) − val(a ⊓ b) and rd(a, b) = val(a ⊔ b) − val(a ⊓ b) = rel(a, b) + rel(b, a). On a continuous rank lattice, val(⊤) is the total rank.
- **Index types and matrices.** ι, κ, ρ and J are finite types, and W^ι is the R-module of functions ι → W.
  - A κ × ι matrix t over a commutative ring R acts by (t·x)_k = Σ_i t_ki·x_i. As an R-linear map W^ι → W^κ this is the sum over i of t_ki times the i-th projection, built from Mathlib `LinearMap.pi` and `LinearMap.proj`; in the Lean file it is `matrixAct`. Mathlib's `Matrix.mulVec` covers only W = R, where the two agree. For square matrices, κ = ι with decidable equality on ι, `matrixAct t` is the action of t through Mathlib's scoped instance `Matrix.Module.matrixModule` of ι × ι matrices on ι → W (`Matrix.Module.smul_apply`); the roadmap uses rectangular matrices, so it keeps `matrixAct`.
  - tA is the image of a submodule A, and t⁻¹B is the preimage of B.
  - A formalisation may index the families Sub(ι) by all types. Every axiom and theorem here concerns finite ones.
- **Values.** Relative sizes take values in [0, ∞], with 0·∞ = 0. Ranks, val, moments and pairings are real.
- **Measures.** Measures on ℝ and ℝ² are finite Borel measures, and Leb is Lebesgue measure. Q(a, b) = [a, ∞) × [b, ∞) is the closed upper quadrant at (a, b). An upper set of ℝ is a set U with a ∈ U and a ≤ b imply b ∈ U.
- **Supermodularity.** f is supermodular on a sublattice P if f(S) + f(T) ≤ f(S ⊔ T) + f(S ⊓ T) for S, T ∈ P. Equivalently, −f is Tau Ceti `TauCeti.IsSubmodular` on P.
- **Partial objects.** The joint rank measure and the coupling of 4.1 are given by existence and uniqueness statements. The square-integrable filtrations form a set of functions ℝ → L cut out by a predicate, and convolution is a formula proved to satisfy it. A formalisation may give junk values outside the hypotheses, and no statement depends on them.
- **Routes.** Every route below is complete from Mathlib, Tau Ceti, the cited sections of VonNeumannAlgebras and earlier sections, with two exceptions, which name the step that carries the difficulty:
  - 11.2 outlines the construction of congruence quotients;
  - 11.5(a) outlines the diagonal choice of representatives along a countable family of members of the ultrafilter with empty intersection; its remaining case, an ultrafilter closed under countable intersections, is complete.
- **Sources.** AAC26 locates statements, with SS = P/Framework/SubmoduleSystems and MU = P/MetricUltralimits under its folder projects/11-abc-roth-subspace-class-groups/src/. The terminology (real-valued lattices, L² filtrations, submodule systems, measured and finite-mass systems) and the letters val and rel are the source's; none of its machine-made theorem names is used, no declaration name of the companion file is one of its declaration names (a few field names that Mathlib's conventions dictate coincide), and the statements here are self-contained. Li21 and Loc10 are classical comparisons.
- **Formal statements.** The headline statements are stated against the pinned Mathlib and Tau Ceti in the companion Lean file, in the namespace of this roadmap, and each declaration is named at its section below. There:
  - real-valued and continuous rank lattices are predicates on a function val on a lattice, `IsRealValuedLattice` and `IsContinuousRankLattice`, with rd and rel as `rankDist` and `relRank`;
  - the filtration strand takes a continuous rank lattice with its complete-lattice structure, which exists and is unique by 1.3(d), so that the joins and meets of 3.1 and 7.1 are those of the lattice; L² filtrations are the functions ℝ → L satisfying `IsSquareIntegrableFiltration`, and `SquareIntegrableFiltration` is their set as a type;
  - a joint rank measure is a measure satisfying `IsJointRankMeasure`, and moments are integrals against it; the distance is `filtrationDist`, defined by the formula of 5.1, and the completeness statement takes a metric on the filtrations tied to it, whose existence is the theorem of 5.3;
  - a submodule system is a family D(ι) of sets of submodules of W^ι, indexed by all types ι of the lowest universe, with the axioms required for finite ι (`IsSubmoduleSystem`), and `distLattice` is the sublattice of distinguished subspaces of W^ι; morphisms and congruence preorders are families of maps and relations on all submodules, with the conditions required on distinguished ones (`IsSystemHom`, `IsCongruencePreorder`); a relative size is defined on all pairs of submodules, with its axioms required on distinguished ones (`IsMeasuredSystem`, `IsFiniteMassSystem`).

  Every headline statement is in the Lean file. The other targets, their Checks and the worked examples are not restated there; among them is rank–nullity in a measured system (10.2), which follows from three of the axioms of 10.1.

## Layer 1: Real-valued lattices and the rank distance

### 1.1 Real-valued lattices

A real-valued lattice is a lattice L with a function val : L → ℝ such that:

- (i) val(a ⊔ b) + val(a ⊓ b) = val(a) + val(b) for all a, b;
- (ii) a < b implies val(a) < val(b);
- (iii) every increasing sequence a₀ ≤ a₁ ≤ ⋯ with val(a_n) bounded above has an upper bound b with val(a_n) → val(b);
- (iv) every decreasing sequence with val(a_n) bounded below has a lower bound b with val(a_n) → val(b).

A continuous rank lattice is a real-valued lattice that is a bounded lattice, with least element ⊥ and greatest element ⊤, such that val(⊥) = 0. Completeness as a lattice is then a theorem (1.3) rather than part of the definition. Lean: `IsRealValuedLattice` and `IsContinuousRankLattice`, with rd and rel as `rankDist` and `relRank`.

**Theorem.** A real-valued lattice is modular. Lean: `IsRealValuedLattice.isModularLattice`.

Route: let x ≤ z and y be given, and put u = x ⊔ (y ⊓ z) and v = (x ⊔ y) ⊓ z. Then u ≤ v. Apply (i) to the pairs (x, y ⊓ z), (x ⊔ y, z), (x, y) and (y, z), using x ⊓ (y ⊓ z) = x ⊓ y and (x ⊔ y) ⊔ z = y ⊔ z, to get val(u) = val(v). Then (ii) gives u = v. By (ii), val is monotone, and on a continuous rank lattice it takes values in [0, val(⊤)]. Moreover rel(a, b) ≥ 0, and rel(a, b) = 0 exactly when a ≤ b.

*Needs:* Mathlib `IsModularLattice`, `BoundedOrder`.

**Checks.**

- *Pentagon.* Take 0 < a < c < 1 together with b, where a ⊔ b = c ⊔ b = 1 and a ⊓ b = c ⊓ b = 0. Here (i) forces val(a) = val(1) + val(0) − val(b) = val(c), against (ii). So no val exists, as modularity predicts.
- *Subgroups of ℤ.* This lattice is modular but carries no val. Suppose it did. The chains 2ⁿℤ and 3·2ⁿℤ both have meet 0, so (iv) gives val(2ⁿℤ) → val(0) and val(3·2ⁿℤ) → val(0). Condition (i) for 3ℤ and 2ⁿℤ reads val(ℤ) + val(3·2ⁿℤ) = val(3ℤ) + val(2ⁿℤ). In the limit this gives val(ℤ) = val(3ℤ), against (ii). Conditions (i)–(iii) alone do hold for one function here: val(0) = 0 and val(nℤ) = Σ_p 2^(−p)·2^(−v_p(n)) for n ≥ 1, summed over the primes p, with v_p the p-adic valuation. It is modular because gcd and lcm take the minimum and the maximum of each v_p. It is strictly monotone because nℤ ⊊ mℤ means that m properly divides n, so v_p(n) ≥ v_p(m) for every p with strict inequality for some p, and every nonzero subgroup has positive val. It satisfies (iii) because increasing chains of subgroups of ℤ are stationary. On the chain 2ⁿℤ its values tend to Σ_(p≠2) 2^(−p) > 0 = val(0), the value at the only lower bound. So (iv) is not implied by (i)–(iii).
- *Chains.* [0, 1] with val the identity is a continuous rank lattice. ℚ ∩ [0, 1] is not: the increasing rational approximations of 1/√2 have no upper bound b with val(b) = 1/√2. ℕ with val(n) = n is a real-valued lattice without ⊤.
- *Integer ranks.* For a Tau Ceti `TauCeti.RankDegree` on L, its rank cast to ℝ makes L a real-valued lattice. Conditions (i) and (ii) are its modularity and strict monotonicity. For (iii) and (iv), the ranks along a monotone sequence form a bounded monotone sequence in ℕ, so they are eventually constant. Then the sequence itself is eventually constant by (ii), and its final value is the required bound.
- *Degenerate.* The one-point lattice with val = 0 is a continuous rank lattice of total rank 0.

(AAC26, SS/MeasuredSystems/RealValuedLattice.lean for the definitions, SS/MeasuredSystems/DirectedPartialSups.lean for modularity and the facts on rel.) Classical comparison: valuations and positive valuations on lattices (Loc10, Definition 3).

### 1.2 The rank distance

In a real-valued lattice:

- (a) rel(a, c) ≤ rel(a, b) + rel(b, c). Moreover rel(a, b) = val(a ⊔ b) − val(b), so rel is increasing in a and decreasing in b.
- (b) rd is a metric on L, and val is 1-Lipschitz for rd. Lean: `IsRealValuedLattice.exists_metricSpace`, for the metric.
- (c) The joint Lipschitz inequality rd(a ⊔ a′, b ⊔ b′) + rd(a ⊓ a′, b ⊓ b′) ≤ rd(a, b) + rd(a′, b′) holds. In particular ⊔ and ⊓ are jointly continuous, and for comparable a ≤ b, rd(a, b) = val(b) − val(a).

Route:

- (a) The join of a ⊓ b and b ⊓ c lies below b, and their meet lies below a ⊓ c. So (i) and monotonicity give val(a ⊓ b) + val(b ⊓ c) ≤ val(b) + val(a ⊓ c), which rearranges to the triangle inequality.
- (b) Symmetry is clear, and the triangle inequality for rd follows from (a). If rd(a, b) = 0, then a ⊓ b = a ⊔ b by (ii), so a = b. For the Lipschitz bound, abs(val(a) − val(b)) ≤ max(rel(a, b), rel(b, a)).
- (c) First prove rd(a ⊔ c, b ⊔ c) + rd(a ⊓ c, b ⊓ c) ≤ rd(a, b). Expand the left side as val(a ⊔ b ⊔ c) − val((a ⊔ c) ⊓ (b ⊔ c)) + val((a ⊓ c) ⊔ (b ⊓ c)) − val(a ⊓ b ⊓ c).
  - (a ⊓ b) ⊔ c lies below (a ⊔ c) ⊓ (b ⊔ c), so the second term is at most −val((a ⊓ b) ⊔ c).
  - (a ⊔ b) ⊓ c lies above (a ⊓ c) ⊔ (b ⊓ c), so the third term is at most val((a ⊔ b) ⊓ c).
  - Applying (i) to the pairs (a ⊔ b, c) and (a ⊓ b, c) then gives the bound.

  Use this with c = a′, then with the roles of a′, b′ and c = b, and add by the triangle inequality.

*Needs:* 1.1; Mathlib `MetricSpace`.

**Checks.**

- On [0, 1] with val the identity, rd(a, b) = abs(a − b).
- In the subspaces of K² with val the dimension, two distinct lines are at rank distance 2 − 0 = 2, and a line is at distance 1 from 0 and from K².
- In the measure algebra (1.4(b)), rd([A], [B]) = μ(A △ B), the Tau Ceti distance `TauCeti.FiniteMeasuredSets.dist_mk_mk`.
- *Sharpness and strictness in (c).* In [0, 1] with a = 0.1, a′ = 0.6, b = 0.3 and b′ = 0.9, both sides equal 0.3 + 0.2 = 0.5, so the sum on the right cannot be replaced by its larger term. In the subspaces of K² with val the dimension, take a = b′ = ℓ₁ and a′ = b = ℓ₂ for distinct lines. The left side is rd(K², K²) + rd(0, 0) = 0 and the right side is 2 + 2 = 4.

(AAC26, SS/MeasuredSystems/RealValuedLattice.lean, SS/MeasuredSystems/DirectedPartialSups.lean, SS/L2Filtrations/AEqTop.lean.) Classical comparison: the valuation metric on a distributive lattice (Loc10, Lemma 4).

### 1.3 Directed joins, completeness and intervals

In a real-valued lattice:

- (a) The bound in (iii) is the least upper bound of the sequence, and the bound in (iv) its greatest lower bound.
- (b) Every nonempty directed subset D with val bounded above on D has a least upper bound s, and val(s) = sup of val over D. Dually, every nonempty codirected subset with val bounded below has a greatest lower bound, and val of it is the infimum.
- (c) (L, rd) is a complete metric space. Lean: `IsRealValuedLattice.completeSpace`, for a metric on L whose distance is rd.
- (d) A continuous rank lattice is a complete lattice. In it, b ⊓ ⨆_i a_i = ⨆_i (b ⊓ a_i) for every directed family (a_i), and b ⊔ ⨅_i a_i = ⨅_i (b ⊔ a_i) for every codirected family. Lean: `IsContinuousRankLattice.exists_isLUB` (every subset has a least upper bound), `IsContinuousRankLattice.isLUB_inf_image` and `IsContinuousRankLattice.isGLB_sup_image`, for directed and codirected subsets. The complete-lattice structure meant here, in the Conventions and in Layers 3–8, is the one whose order, ⊔, ⊓, ⊤ and ⊥ are the given ones, with the join of a subset S its least upper bound and the meet of S the least upper bound of its lower bounds. Mathlib's `CompleteLattice` extends a lattice with bounds by these two operations and their least-upper-bound and greatest-lower-bound properties, so a formalisation builds it from `IsContinuousRankLattice.exists_isLUB`, and this is how the lattices Sub(ι) of 10.3 receive their L² filtrations.
- (e) For b ≤ a in a continuous rank lattice, the interval [b, a] with val − val(b) is a continuous rank lattice. The map u ↦ (u ⊓ a) ⊔ b from L onto [b, a] is monotone and 1-Lipschitz for rd, and sends ⊤ to a and ⊥ to b.

Route:

- (b) Choose an increasing sequence e_n in D with val(e_n) → sup val; this uses directedness. Let b be given by (iii). For x ∈ D choose e ∈ D above both x and e_n. Then rel(x, b) ≤ rel(x, e_n) = val(x ⊔ e_n) − val(e_n) ≤ val(e) − val(e_n) → 0. So x ≤ b by 1.1, and b is an upper bound. For any upper bound c of D, rel(b, c) ≤ val(b) − val(e_n) → 0, so b ≤ c. Part (a) is the case of a chain, and codirected sets are dual.
- (c) A Cauchy sequence has a subsequence with Σ_n rd(u_n, u_(n+1)) < ∞, and val(u_n) converges by 1.2(b).
  - Adjoining u_(N+1) to a finite join containing u_N raises val by rel(u_(N+1), ·) ≤ rd(u_N, u_(N+1)). So the tail joins v_n = ⨆_(k≥n) u_k exist by (b), with val(v_n) − val(u_n) ≤ Σ_(k≥n) rd(u_k, u_(k+1)).
  - The v_n decrease and have a meet w by (b), and rd(u_n, w) ≤ (val(v_n) − val(u_n)) + (val(v_n) − val(w)) → 0.
- (d) Every subset S has as its join the join of the directed set of finite joins of S ∪ {⊥}, which exists by (b) since val ≤ val(⊤). Dually for meets. For the distributive law put s = ⨆_i a_i. Then ⨆_i (b ⊓ a_i) ≤ b ⊓ s, and by 1.2(c), val(b ⊓ s) − val(b ⊓ a_i) ≤ rd(s, a_i) = val(s) − val(a_i). The infimum over i of the right side is 0, so val(b ⊓ s) equals val(⨆_i (b ⊓ a_i)) by (b), and 1.1 gives equality. Codirected families are dual.
- (e) Joins and meets of subsets of [b, a] stay in [b, a]. The Lipschitz bound is 1.2(c) applied with a′ = b′ = a and then with a′ = b′ = b.

*Needs:* 1.1, 1.2; Mathlib `CompleteLattice`, `CompleteSpace`, `Metric.complete_of_cauchySeq_tendsto`.

**Checks.**

- In [0, 1], D = [0, 1/2) is directed with join 1/2 and sup val = 1/2.
- *Directedness is needed in (d).* In the subspaces of K² take three distinct lines ℓ₁, ℓ₂, ℓ₃, which form a family that is not directed. Then ℓ₃ ⊓ (ℓ₁ ⊔ ℓ₂) = ℓ₃, while (ℓ₃ ⊓ ℓ₁) ⊔ (ℓ₃ ⊓ ℓ₂) = 0.
- In a real-valued lattice without ⊤, such as ℕ with val(n) = n, the directed set ℕ has unbounded val and no join. So the bound in (b) is needed.
- *Interval.* In [0, 1], the interval [1/4, 1/2] with val − 1/4 has total rank 1/4.

(AAC26, SS/MeasuredSystems/DirectedPartialSups.lean, SS/MeasuredSystems/RealValuedLattice.lean, SS/L2Filtrations/AEqTop.lean.)

### 1.4 Classical continuous rank lattices

- (a) *Modules of finite length.* Let V be a module of finite length over a ring. Its submodules, with val(A) the length of A, form a continuous rank lattice of total rank the length of V. Over a division ring K and a finite-dimensional V, val is the dimension. For V ≠ 0, normalised dimension dim/dim V gives total rank 1.
- (b) *Measure algebras.* For every measure μ, consider the separation quotient of Tau Ceti `TauCeti.FiniteMeasuredSets μ` with val the real measure. It is a real-valued lattice whose rank distance is its metric. If μ is finite, the class of the whole space is its greatest element, and it is a continuous rank lattice of total rank μ.real(univ).
- (c) *Projections of a finite von Neumann algebra.* Let M be a von Neumann algebra with a faithful normal tracial state τ. Its projections, with val = τ, form a continuous rank lattice of total rank 1. For a II₁ factor and its trace, val takes every value in [0, 1].

Route:

- (a) Modularity of length comes from the exact sequence 0 → A ∩ B → A × B → A + B → 0 and Mathlib `Module.length_eq_add_of_exact`. Strict monotonicity holds because a proper inclusion of submodules of finite length raises the length (`Submodule.height_strictMono`). Conditions (iii) and (iv) hold because monotone sequences of submodules of a module of finite length are eventually constant.
- (b) The order on the quotient is inclusion up to null sets (`TauCeti.FiniteMeasuredSets.mk_le_mk_iff`), joins and meets are unions and intersections, and (i) is `MeasureTheory.measure_union_add_inter`. If [A] < [B] then μ(B ∖ A) > 0, which gives (ii). For (iii), replace A_n by A₀ ∪ ⋯ ∪ A_n, which is equal up to null sets. The union then has finite measure equal to the limit, by continuity from below. Condition (iv) holds by continuity from above.
- (c) Condition (i) holds because p ∨ q − p and q − p ∧ q are Murray–von Neumann equivalent (Kaplansky's parallelogram law, VonNeumannAlgebras Layer 2) and τ is tracial (the tracial predicate of VonNeumannAlgebras V4.Normality). Condition (ii) is faithfulness. For (iii), the join of an increasing sequence of projections is its strong limit (Vigier's theorem, VonNeumannAlgebras Layer 2), and normality, which VonNeumannAlgebras V4.Core defines as preservation of bounded increasing nets, gives τ(⨆ p_n) = sup τ(p_n). Condition (iv) follows by p ↦ 1 − p. For a II₁ factor, VonNeumannAlgebras Layer 5 supplies the faithful normal trace and every trace value in [0, 1].

  Modularity of these projection lattices then follows from 1.1. The general statement, that the projections of M form a modular lattice exactly when M is finite, belongs to VonNeumannAlgebras V5.LatticeFinite.

*Needs:* 1.1, 1.3; Mathlib `Module.length`, `Module.length_eq_add_of_exact`, `Submodule.height_strictMono`, `Submodule.finrank_sup_add_finrank_inf_eq`, `MeasureTheory.measure_union_add_inter`; Tau Ceti `TauCeti.FiniteMeasuredSets`, `TauCeti.FiniteMeasuredSets.mk_le_mk_iff`, `TauCeti.FiniteMeasuredSets.mk_eq_mk_iff_ae_eq`, `TauCeti.FiniteMeasuredSets.dist_mk_mk`; VonNeumannAlgebras Layer 2 (projection lattice, Vigier's theorem, Kaplansky's parallelogram law), V4.Core (normality as preservation of bounded increasing nets), V4.Normality (the tracial predicate), Layer 5 (the faithful normal trace of a II₁ factor, exists_faithful_tracialState there, and its values).

**Checks.**

- *M₂(ℂ) with its normalised trace.* Its projections are 0, 1 and the lines of ℂ², with val 0, 1 and 1/2. This is (a) for ℂ² with normalised dimension.
- *ℓ∞ on two points.* For ℓ∞({1, 2}) with τ(f) = (f(1) + f(2))/2, the projections are the subsets of {1, 2} with val half the cardinality. This is (b) for the uniform probability on two points.
- *Lebesgue measure on [0, 1].* val([0, a]) = a, and rd([0, a], [0, b]) = abs(a − b). For Lebesgue measure on ℝ, (b) gives a real-valued lattice without ⊤: the classes of [0, n] have unbounded val, so (iii) does not apply to them.
- *Finite length is needed in (a).* ℤ as a ℤ-module is not of finite length, and its submodule lattice carries no val at all (1.1, Checks).
- *The zero space in (a).* For V = 0 the submodule lattice has one point, and val(⊥) = 0 forces total rank 0 (1.1, Checks). Normalised dimension would be 0/0 there, and no rescaling gives total rank 1.

The routes of 1.4 rest only on the library and roadmap results named in its *Needs* line.

### Examples

The submodules of a module of finite length; the subspaces of K² with three distinct lines; the measure algebra of Lebesgue measure on [0, 1]; the projections of M₂(ℂ) and of a II₁ factor; the chain [0, 1]; the pentagon and the subgroups of ℤ, which carry no val.

### Dependencies

1.1 uses Mathlib's modular lattices. 1.2 uses 1.1. 1.3 uses 1.1–1.2. 1.4 uses 1.1 and 1.3, Mathlib's module length, the Tau Ceti measure algebra and VonNeumannAlgebras Layers 2, 4 and 5.

## Layer 2: Two decreasing chains in a modular lattice

### 2.1 The staircase identity

Let L be a modular lattice with a least element ⊥, and m ≥ 1. Let u₁ ≥ ⋯ ≥ u_m and w₁ ≤ ⋯ ≤ w_m be elements of L, and put u_(m+1) = w₀ = ⊥. Then

⨆_(1≤i≤m) (u_i ⊓ w_i) = ⨅_(0≤i≤m) (u_(i+1) ⊔ w_i).

Route: induction on m. For m = 1 both sides equal u₁ ⊓ w₁. For m ≥ 2, let A be the meet of the first m − 1 factors u_(i+1) ⊔ w_i, 0 ≤ i ≤ m − 2. By the case m − 1, the join of the first m − 1 terms is A ⊓ w_(m−1), and u_m ≤ A. Apply the modular law twice: first with the small element u_m ⊓ w_m below A, then with w_(m−1) below w_m. This gives (A ⊓ w_(m−1)) ⊔ (u_m ⊓ w_m) = A ⊓ (w_(m−1) ⊔ (u_m ⊓ w_m)) = A ⊓ (u_m ⊔ w_(m−1)) ⊓ w_m.

*Needs:* Mathlib `IsModularLattice`, `sup_inf_assoc_of_le`.

**Checks.**

- *A chain.* In [0, 1] with u = (0.8, 0.3) and w = (0.5, 0.9), the left side is max(0.5, 0.3) = 0.5 and the right side is min(0.8, max(0.3, 0.5), 0.9) = 0.5.
- *Modularity is needed.* In the pentagon of 1.1 take u = (c, a) and w = (b, 1). The left side is (c ⊓ b) ⊔ a = a, but the right side is c ⊓ (a ⊔ b) ⊓ 1 = c.

The staircase identity, and the route of 2.2 through it, are this roadmap's; AAC26 proves the meet formula of 2.2 directly, by induction on the sizes of s and t (2.2).

### 2.2 Meets of joins of two chains

Let L be a modular lattice with ⊥, let P and Q be linearly ordered sets, and let x : P → L and y : Q → L be decreasing. Write e(p) = x(p₁) ⊓ y(p₂) for p ∈ P × Q, and E(s) = ⨆_(p∈s) e(p) for finite s ⊆ P × Q, the empty join being ⊥. For finite s, t ⊆ P × Q,

E(s) ⊓ E(t) = ⨆_((p,q) ∈ s × t) x(max(p₁, q₁)) ⊓ y(max(p₂, q₂)).

Consequently, give P × Q the componentwise order. Since e is decreasing, E(s) depends only on the upper set ↑s generated by s. On finitely generated upper sets U, U′, the map ↑s ↦ E(s) is a lattice homomorphism into L: it sends U ∩ U′ to the meet and U ∪ U′ to the join. Its image is a distributive sublattice, on which val is a valuation in the sense of inclusion–exclusion whenever L carries a modular val.

Route:

- Since x and y are decreasing on chains, e(p) ⊓ e(q) = x(max(p₁, q₁)) ⊓ y(max(p₂, q₂)). So the right side lies below the left. Assume s and t are nonempty.
- Let α₁ < ⋯ < α_m be the first coordinates occurring in s ∪ t, and put u_i = x(α_i). For v = s or t, let w_i(v) be the join of the y(p₂) over p ∈ v with p₁ ≤ α_i. It is ⊥ or a value of y, and it increases with i.
- Then E(v) = ⨆_i (u_i ⊓ w_i(v)), so by 2.1, E(v) = ⨅_i (u_(i+1) ⊔ w_i(v)). For each i, the elements w_i(s) and w_i(t) are comparable, so (u_(i+1) ⊔ w_i(s)) ⊓ (u_(i+1) ⊔ w_i(t)) = u_(i+1) ⊔ (w_i(s) ⊓ w_i(t)).
- By 2.1 again, E(s) ⊓ E(t) = ⨆_i (u_i ⊓ w_i(s) ⊓ w_i(t)). Each term of this join is ⊥ or lies below e(p) ⊓ e(q) for some p ∈ s and q ∈ t.
- ↑s ∩ ↑t = ↑{max(p, q) : p ∈ s, q ∈ t}, since r ≥ p and r ≥ q exactly when r ≥ max(p, q). This gives the statement on upper sets.

An induction on the sizes of s and t gives another route.

*Needs:* 2.1.

**Checks.**

- *Measure algebra.* Let x(a) = [X ≥ a] and y(b) = [Y ≥ b] for random variables X, Y. Then E(s) is the event that (X, Y) lies in the union of the quadrants Q(p), p ∈ s. The identity says that the intersection of two such unions is the union of the pairwise intersections Q(p) ∩ Q(q) = Q(max(p, q)).
- *Two lines in K².* Take x = (K², ℓ₁) and y = (K², ℓ₂) on P = Q = {1 < 2}, s = {(2, 1), (1, 2)} and t = {(2, 2)}. Then E(s) = ℓ₁ ⊔ ℓ₂ = K² and E(t) = ℓ₁ ⊓ ℓ₂ = 0. Both sides equal 0. This lattice is modular and not distributive.

(AAC26, SS/MeasuredSystems/DirectedPartialSups.lean, SS/MeasuredSystems/CardDistBoundCondition.lean.)

### Examples

Chains in [0, 1]; quadrant events in a measure algebra; flags in K²; the pentagon as the non-modular witness.

### Dependencies

2.1 uses Mathlib's modular law. 2.2 uses 2.1. Neither uses Layer 1. 2.2 serves 7.1 and 8.2.

## Layer 3: Square-integrable filtrations and their operations

### 3.1 L² filtrations

Let L be a continuous rank lattice. An L² filtration of L is a map x : ℝ → L, a ↦ x_a, such that:

- (1) a ≤ b implies x_b ≤ x_a;
- (2) x_a = ⨅_(b<a) x_b for every a;
- (3) ⨆_a x_a = ⊤;
- (4) ⨅_a x_a = ⊥;
- (5) a ↦ a·val(x_a) is integrable on (0, ∞);
- (6) a ↦ a·(val(⊤) − val(x_a)) is integrable on (−∞, 0).

The levelwise order, x ≤ y when x_a ≤ y_a for every a, is a partial order on L² filtrations. The rank function a ↦ val(x_a) is decreasing and left-continuous, with limit val(⊤) at −∞ and 0 at +∞ (1.3). Lean: `IsSquareIntegrableFiltration`, on L with its complete-lattice structure (1.3(d)), and `SquareIntegrableFiltration` for the set of L² filtrations as a type.

*Needs:* 1.1, 1.3; Mathlib `MeasureTheory.IntegrableOn`.

**Checks.**

- *Random variables.* In the measure algebra of a finite measure (1.4(b)), let X be square-integrable. Then the classes x_a = [X ≥ a] form an L² filtration: {X ≥ a} is the intersection of the {X ≥ b}, b < a. Conditions (5) and (6) hold because ∫_0^∞ a·μ(X ≥ a) da = E[(X⁺)²]/2 and ∫_(−∞)^0 abs(a)·μ(X < a) da = E[(X⁻)²]/2.
- *Second moment is needed.* For X Cauchy-distributed, μ(X ≥ a) ~ 1/(πa), so ∫ a·μ(X ≥ a) da diverges and (5) fails.
- *Left-continuity is needed.* For X = 0 and a nonzero measure, the classes [X > a] are ⊤ for a < 0 and ⊥ for a ≥ 0. At a = 0 the meet of the earlier values is ⊤ ≠ ⊥, so (2) fails.
- *Weighted flags.* In K² with a line ℓ: ⊤ for a ≤ 0, ℓ for 0 < a ≤ 1, and 0 for a > 1.
- *Total rank 0.* If val(⊤) = 0 then ⊤ = ⊥, and there is exactly one L² filtration.

(AAC26, SS/L2Filtrations/L2Filtration.lean, SS/L2Filtrations/AntiIoiSubsetIoi.lean.)

### 3.2 Constants, one-step and finite-step filtrations

For c ∈ ℝ and S ∈ L:

- const_c is ⊤ for a ≤ c and ⊥ for a > c, and 0 = const_0;
- the one-step filtration 1_S is ⊤ for a ≤ 0, S for 0 < a ≤ 1, and ⊥ for a > 1;
- shift_c(x) has value x_(a−c) at a.

A finite-step filtration is an L² filtration with finitely many values. These are exactly the following: there are levels β₁ < ⋯ < β_p and values ⊤ = S₁ ≥ S₂ ≥ ⋯ ≥ S_p, with x_a = ⊤ for a ≤ β₁, x_a = S_i for β_(i−1) < a ≤ β_i, and x_a = ⊥ for a > β_p. Each of const_c, 1_S and shift_c(x) is an L² filtration.

Route:

- Left-continuity forces the values to be attained on intervals of the form (β_(i−1), β_i].
- Conditions (5) and (6) hold because a finite-step filtration equals ⊤ below one level and ⊥ above another.
- For the shift, conditions (5) and (6) follow by the change of variable a ↦ a − c, since (a + c)² ≤ 2a² + 2c².

*Needs:* 3.1.

**Checks.**

- 1_⊤ = const_1 and 1_⊥ = const_0 = 0. Also shift_c(const_e) = const_(c+e).
- val((const_c)_a) = val(⊤) for a ≤ c and 0 for a > c.

(AAC26, SS/L2Filtrations/CompStep.lean, SS/L2Filtrations/CellGt.lean.)

### 3.3 Reparametrisation

Let φ : ℝ → ℝ be increasing, with abs(φ(a)) ≤ C·(1 + abs(a)) for some C. For an L² filtration x, define (φ∘x)_a = ⨆ {x_b : a ≤ φ(b)}.

- (a) φ∘x is an L² filtration. Moreover id∘x = x and ψ∘(φ∘x) = (ψ∘φ)∘x.
- (b) The operations of 3.2 and the usual step maps are all of this form:
  - shift_c(x) = (s ↦ s + c)∘x, and const_c = (s ↦ c)∘x;
  - the dilation t·x = (s ↦ ts)∘x for t ≥ 0, with (t·x)_a = x_(a/t) for t > 0 and 0·x = 0;
  - the truncation at A ≥ 0, which is ⊤ for a ≤ −A, x_a for −A < a ≤ A and ⊥ for a > A, equals (s ↦ max(−A, min(s, A)))∘x;
  - the discretisation with mesh δ > 0 and offset θ, which has value x_(θ + δ⌈(a − θ)/δ⌉) at a, equals (s ↦ θ + δ⌊(s − θ)/δ⌋)∘x.

Route:

- *Upper sets.* U_a = {b : a ≤ φ(b)} is an upper set, decreasing in a with U_a = ⋂_(a′<a) U_(a′). Its join is ⊥ if U_a is empty and ⊤ if U_a = ℝ (by (3)). Otherwise the join is x at inf U_a if the infimum is attained, and ⨆_(b > inf U_a) x_b if not.
- *Left-continuity.* Put β = sup over a′ < a of inf U_(a′). If inf U_(a′) < β for every a′ < a, then φ(β) ≥ a, so β ∈ U_a. Left-continuity of x then gives ⨅_(a′<a) (φ∘x)_(a′) = x_β = (φ∘x)_a. Otherwise the infima stabilise and the joins agree eventually.
- *Conditions (3) and (4).* They follow from 1.3(b): U_a increases to ℝ as a → −∞, and decreases to the empty set as a → +∞.
- *Conditions (5) and (6).* For C > 0 and a > max(φ(0), 0), every b ∈ U_a is positive with C(1 + b) ≥ a. So (φ∘x)_a ≤ x_(a/C − 1). Dually, (φ∘x)_a ≥ x_(a/C + 1) for a < min(φ(0), 0). Then (5) and (6) follow by an affine change of variable.
- *Composition.* φ(c) ≥ b and ψ(b) ≥ a imply ψ(φ(c)) ≥ a, and b = φ(c) gives the converse.
- *Step maps.* Each identity in (b) is a computation of U_a. For example, for the discretisation, U_a = [θ + δ⌈(a − θ)/δ⌉, ∞).

*Needs:* 1.3, 3.1, 3.2.

**Checks.**

- *Measure algebra.* For x the filtration of X, φ∘x is the filtration of φ(X), because φ(X) ≥ a exactly when X ∈ U_a. In particular 2·(3·x) = 6·x, and the truncation at A is the filtration of the clamped variable.
- *Monotonicity of φ is needed.* For φ(s) = −s, U_a = (−∞, −a] and the formula gives ⊤ at every level, so (4) fails when val(⊤) > 0. Opposite filtrations lie outside this roadmap; they belong to ContinuousRankLatticesAndFiltrationsPartII, which continues it.
- *Linear growth is needed.* Take X with density proportional to abs(s)^(−4) for abs(s) ≥ 1. Then E[X²] < ∞ but E[X⁶] = ∞, so (s ↦ s³)∘x is not an L² filtration.

(AAC26, SS/L2Filtrations/CompStep.lean, SS/L2Filtrations/AntiIoiSubsetIoi.lean, SS/L2Filtrations/AddIdentity.lean.)

### 3.4 Images under maps of controlled rank

Let L, L′ be continuous rank lattices and f : L → L′ monotone, with f(⊤) = ⊤ and f(⊥) = ⊥. Suppose there is C ≥ 0 with val′(f(a)) − val′(f(b)) ≤ C·(val(a) − val(b)) whenever b ≤ a. Then a ↦ f(x_a) is an L² filtration of L′ for every L² filtration x of L.

This covers three cases:

- Every monotone f with val′∘f = val and f(⊤) = ⊤ (C = 1). Here f(⊥) = ⊥ follows from (ii), since val′(f(⊥)) = 0.
- The interval filtration c ↦ (x_c ⊓ a) ⊔ b of [b, a] for b ≤ a, through 1.3(e) with C = 1.
- The power map U ↦ U^ι of a finite-mass submodule system. This case is a forward example: the Checks of 10.3 apply 3.4 to it, and the statement and route of 3.4 do not use it.

Route:

- *Left-continuity.* f(x_a) ≤ ⨅_(b<a) f(x_b), and val′(f(x_b)) − val′(f(x_a)) ≤ C·(val(x_b) − val(x_a)) → 0. Then 1.3(b) and (ii) give equality.
- *Conditions (3)–(6).* They follow from val′(f(x_a)) ≤ C·val(x_a) and val′(⊤) − val′(f(x_a)) ≤ C·(val(⊤) − val(x_a)).

*Needs:* 1.3, 3.1.

**Checks.**

- *Doubling.* Let f send a subspace U of K² to U × U in K⁴, with val the dimension. Then C = 2, and the image of 1_ℓ is ⊤ for a ≤ 0, ℓ × ℓ for 0 < a ≤ 1, and 0 after.
- *f(⊥) = ⊥ is needed.* For f constantly ⊤ and val′(⊤) > 0, the image violates (4).
- *Bounded increments are needed.* On the chain [0, 1], take f(u) = √u and x_a = 1 for a ≤ 1, x_a = a^(−3) for a > 1. This x satisfies (5), but the image has f(x_a) = a^(−3/2) for a > 1, and ∫_1^∞ a·a^(−3/2) da diverges, so the image fails (5).

(AAC26, SS/L2Filtrations/CompStep.lean, SS/L2Filtrations/IsClosedMembership.lean, SS/MeasuredSystems/FiniteMassSubmoduleSystemSub.lean.)

### Examples

Level sets of square-integrable random variables; weighted flags in K²; const_c, 1_S and their shifts; dilations, truncations and discretisations as reparametrisations; the doubling map of K².

### Dependencies

3.1 uses Layer 1. 3.2 uses 3.1. 3.3 uses 3.1–3.2 and 1.3. 3.4 uses 3.1 and 1.3(e).

## Layer 4: Bivariate survival functions and the joint rank measure

### 4.1 Bivariate survival functions

Let G : ℝ × ℝ → ℝ satisfy four conditions:

- (a) G is bounded and nonnegative;
- (b) G is 2-increasing: G(a, b) − G(a′, b) − G(a, b′) + G(a′, b′) ≥ 0 for a ≤ a′ and b ≤ b′;
- (c) G is left-continuous in each variable separately;
- (d) sup_b G(a, b) → 0 as a → +∞, and sup_a G(a, b) → 0 as b → +∞.

Then there is exactly one finite Borel measure ν on ℝ² with ν(Q(a, b)) = G(a, b) for all a, b. Its total mass is sup G, and its marginals are the measures with survival functions sup_b G(·, b) and sup_a G(a, ·). Conversely, the quadrant function of every finite Borel measure on ℝ² satisfies (a)–(d). This is the two-variable form of the Stieltjes correspondence, in survival form. In one variable it is Mathlib's Stieltjes measure after the reflection a ↦ −a, which exchanges left and right continuity. Lean: `existsUnique_measure_Ici_prod_Ici`, for the existence and uniqueness, with (a) as 0 ≤ G ≤ C for some C and (d) in the equivalent form: for every ε > 0 there is A with G(a, b) ≤ ε whenever a ≥ A, for all b, and symmetrically.

Route:

- *Consequences of G ≥ 0, (b) and (d).* 0 ≤ G(a′, b) ≤ sup_b G(a′, b) → 0 as a′ → +∞, so letting a′ → +∞ in (b) gives G(a, b) ≥ G(a, b′) for b ≤ b′; likewise in a. So G is decreasing in each variable, each G(·, b) is a left-continuous survival function with limit 0 at +∞, and F(a) = sup_b G(a, b) = lim_(b→−∞) G(a, b) is decreasing.
- *Slice measures.* Let m_b be the measure on ℝ with survival function G(·, b). Since a ↦ G(a, b) − G(a, c) is again a left-continuous survival function for b ≤ c, decreasing by (b), it gives m_c ≤ m_b. As b → −∞ the m_b increase to a finite measure μ with μ([a, ∞)) = F(a), so F is left-continuous and m_b ≤ μ. A supremum of left-continuous decreasing functions alone need not be left-continuous (the indicators of (−∞, −1/n] increase to that of (−∞, 0)); (b) is what makes F one here. The decreasing limit of m_c as c ↑ b is a measure that agrees with m_b on every [a, ∞). So b ↦ m_b(A) is left-continuous for every Borel A, by `MeasureTheory.Measure.ext_of_Ici`.
- *Coupling.* For rational q, choose versions g_q of the Radon–Nikodym derivatives dm_q/dμ with values in [0, 1] that decrease in q. By monotone convergence and (d), they tend to 1 as q → −∞ and to 0 as q → +∞, μ-almost everywhere. On ℝ × (0, 1) with μ ⊗ Leb put Y(s, u) = sup {q ∈ ℚ : u < g_q(s)}, and let ν be the law of (s, Y). Then {Y ≥ b} = ⋂_(c<b, c∈ℚ) {u < g_c(s)}, so ν(A × [b, ∞)) = ∫_A inf_(c<b) g_c dμ = m_b(A), by monotone convergence and left-continuity in b. With A = [a, ∞) this gives ν(Q(a, b)) = G(a, b).
- *Uniqueness.* The quadrants form a π-system generating the Borel sets of ℝ², and the total masses agree (`MeasureTheory.ext_of_generate_finite`).
- *Converse.* Inclusion–exclusion, and continuity of measures along decreasing quadrants.

*Needs:* Mathlib `StieltjesFunction.measure`, `MeasureTheory.Measure.ext_of_Ici`, `MeasureTheory.Measure.rnDeriv`, `MeasureTheory.Measure.rnDeriv_le_one_of_le`, `MeasureTheory.Measure.withDensity_rnDeriv_eq`, `MeasureTheory.Measure.prod`, `MeasureTheory.Measure.map`, `MeasureTheory.ext_of_generate_finite`.

**Checks.**

- *Products.* G(a, b) = F₁(a)·F₂(b), for survival functions F₁, F₂ of finite measures, gives the product measure.
- *Diagonal.* G(a, b) = F(max(a, b)) gives the image of the measure of F under s ↦ (s, s).
- *2-increasing is needed.* Let G(a, b) = 1 when a + b ≤ 0, a ≤ 1 and b ≤ 1, and 0 otherwise. It satisfies (a), (c) and (d): each slice is identically 0 or the indicator of a closed half-line (−∞, c], and sup_b G(a, b) is 1 for a ≤ 1 and 0 for a > 1. But its rectangle sum is G(−1, 0) − G(0, 0) − G(−1, 1) + G(0, 1) = 1 − 1 − 1 + 0 = −1, so no measure has it as quadrant function.
- *Left-continuity is needed.* G(a, b) = 1 for a < 0 and b < 0, and 0 otherwise, has limit 1 as a ↑ 0 at b = −1 but value 0 at a = 0. The measure δ_(0,0) has the quadrant function 1 for a ≤ 0 and b ≤ 0 instead.
- *Nonnegativity is needed.* With σ(t) = 1/(1 + e^(−t)), G(a, b) = 1 − σ(a) − σ(b) is bounded and continuous, every rectangle sum in (b) is 0, and sup_b G(a, b) = 1 − σ(a) → 0 as a → +∞, and symmetrically in b. But G(3, 3) = 1 − 2σ(3) ≈ −0.905 < 0, so no measure has it as quadrant function.

(AAC26, SS/L2Filtrations/JointRankMeasure.lean for the existence in the case of the joint rank measure of 4.2, SS/L2Filtrations/ComapAlgebraMap.lean for the coupling of a decreasing family of measures, SS/L2Filtrations/MemLpGtMeasure.lean for the uniqueness of a finite measure on ℝ² with given quadrant values; the statement for a general G is this roadmap's.) No other roadmap owns bivariate distribution or survival functions. CopulasAndDependenceBounds works with copulas and does not treat grounded 2-increasing functions.

### 4.2 The joint rank measure

Let x, y be L² filtrations of a continuous rank lattice L. There is exactly one finite Borel measure ν_(x,y) on ℝ² with ν_(x,y)(Q(a, b)) = val(x_a ⊓ y_b) for all a, b. The rank measure of x is μ_x, the measure on ℝ with μ_x([a, ∞)) = val(x_a). It is the first marginal of ν_(x,y). Lean: `IsJointRankMeasure` for the defining property of ν_(x,y), and `existsUnique_isJointRankMeasure`.

Route: apply 4.1 to G(a, b) = val(x_a ⊓ y_b), checking each hypothesis.

- 0 ≤ G ≤ val(⊤), by 1.1.
- *2-increasing.* For a ≤ a′ and b ≤ b′, the elements x_(a′) ⊓ y_b and x_a ⊓ y_(b′) have their join below x_a ⊓ y_b and their meet equal to x_(a′) ⊓ y_(b′). So (i) and monotonicity give the rectangle inequality.
- *Left-continuity.* It comes from (2) and the codirected half of 1.3(b): x_a ⊓ y_b = ⨅_(c<a) (x_c ⊓ y_b), whose val is the limit.
- *Marginal tails.* By (3) and the directed law, sup_b val(x_a ⊓ y_b) = val(x_a), which tends to 0 by (4).

*Needs:* 1.1, 1.3, 3.1, 4.1.

**Checks.**

- *Measure algebra.* For filtrations of X and Y, ν_(x,y) is the joint law of (X, Y), and μ_x the law of X.
- *Two lines in K².* Use normalised dimension, total rank 1, with distinct lines ℓ₁, ℓ₂.
  - For x = 1_(ℓ₁) and y = 1_(ℓ₂): ν(Q(1, 1)) = 0, ν(Q(1, 0)) = ν(Q(0, 1)) = 1/2 and ν(Q(0, 0)) = 1. So ν = (δ_(1,0) + δ_(0,1))/2.
  - For x = y = 1_ℓ: ν = (δ_(0,0) + δ_(1,1))/2.

  This is the relative position of two flags.

(AAC26, SS/L2Filtrations/JointRankMeasure.lean, SS/L2Filtrations/Slice.lean, SS/L2Filtrations/MemLpGtMeasure.lean.)

### 4.3 Properties of the joint rank measure

For L² filtrations x, y of L:

- (a) the total mass of ν_(x,y) is val(⊤), and its marginals are μ_x and μ_y;
- (b) ν_(y,x) is the image of ν_(x,y) under (s, t) ↦ (t, s), and ν_(x,x) is the image of μ_x under s ↦ (s, s);
- (c) ν_(x,y)([a, ∞) × (−∞, b)) = rel(x_a, y_b);
- (d) ν_(x,y)(U × V) = val(⨆_(a∈U) x_a ⊓ ⨆_(b∈V) y_b) for upper sets U, V of ℝ, with the empty join ⊥;
- (e) *slice measures*: for S ∈ L there is a finite measure σ_(x,S) on ℝ with σ_(x,S)([a, ∞)) = val(S ⊓ x_a). It increases with S, and σ_(x,⊤) = μ_x.

The first moment is m(x) = ∫ a dμ_x(a), and the mixed moment is M(x, y) = ∫ st dν_(x,y)(s, t). Both integrals converge absolutely by 5.1(c), whose proof of convergence uses only the marginals of (a). This is a forward reference, and (a)–(e) do not use the moments.

Route:

- (a)–(c) follow from uniqueness and inclusion–exclusion on quadrants.
- (d) An upper set is ∅, ℝ, [c, ∞) or (c, ∞). The join over (c, ∞) is the directed join ⨆_(a>c) x_a, so (d) follows from 1.3 and continuity of ν along increasing quadrants.
- (e) The function a ↦ val(S ⊓ x_a) is a left-continuous survival function. For T ≤ S, modularity makes val(S ⊓ x_a) − val(T ⊓ x_a) decreasing in a.

*Needs:* 4.2, 1.3.

**Checks.**

- *Two lines.* For x = 1_(ℓ₁) and y = 1_(ℓ₂), ν([1, ∞) × (−∞, 1)) = 1/2 = rel(ℓ₁, ℓ₂), and M(x, y) = 0 while M(x, x) = 1/2.
- *Constants.* μ_(const_c) = val(⊤)·δ_c, and μ_(1_S) = (val(⊤) − val(S))·δ₀ + val(S)·δ₁.

(AAC26, SS/L2Filtrations/JointRankMeasure.lean, SS/L2Filtrations/MemLpGtMeasure.lean for (a) and (b), SS/L2Filtrations/ComapAlgebraMap.lean, SS/L2Filtrations/PowEqMeasure.lean, SS/L2Filtrations/StepEqIndicator.lean.)

### 4.4 Joint measures of reparametrised filtrations

For φ, ψ increasing with linear growth (3.3) and L² filtrations x, y, ν_(φ∘x, ψ∘y) is the image of ν_(x,y) under (s, t) ↦ (φ(s), ψ(t)). In particular:

- μ_(φ∘x) is the image of μ_x under φ;
- ν_(φ∘x, ψ∘x) is the image of μ_x under s ↦ (φ(s), ψ(s));
- for a, b ≥ 0, ν_(a·x, a·y) is the image of ν_(x,y) under scaling by a, and ν_(a·x, b·x) is the image of μ_x under s ↦ (as, bs).

Route: (φ∘x)_a and (ψ∘y)_b are the joins of x over the upper set U = {c : a ≤ φ(c)} and of y over V = {c : b ≤ ψ(c)}. By 4.3(d), val((φ∘x)_a ⊓ (ψ∘y)_b) = ν_(x,y)(U × V), which is the image measure of Q(a, b). Uniqueness (4.2) concludes.

*Needs:* 3.3, 4.2, 4.3.

**Checks.**

- m(t·x) = t·m(x), and m(shift_c(x)) = m(x) + c·val(⊤).
- *Truncation.* μ of the truncation at A is the image of μ_x under s ↦ max(−A, min(s, A)).
- *The case y = x.* ν_(φ∘x, ψ∘x) = (φ, ψ)_* μ_x is the case ContinuousRankLatticesAndFiltrationsPartII uses. For x = 1_ℓ in K² with normalised dimension, φ(s) = 2s and ψ the identity, it gives ν_(2·x, x) = (δ_(0,0) + δ_(2,1))/2.

(AAC26, SS/L2Filtrations/MixedMoment.lean, SS/L2Filtrations/IsClosedMembership.lean.)

### Examples

Joint laws of random variables; products and diagonals as survival functions; the two-line configurations of K² with their measures; constants and one-step filtrations.

### Dependencies

4.1 uses Mathlib's Stieltjes measures, Radon–Nikodym derivatives and π-system uniqueness. 4.2 uses 4.1, 3.1, 1.1 and 1.3. 4.3 uses 4.2. 4.4 uses 3.3 and 4.3.

## Layer 5: The L² distance and moments

### 5.1 Integrated relative ranks and the second moment

For L² filtrations x, y put I(x, y, r) = ∫_ℝ rel(x_a, y_(a−r)) da and d(x, y) = (2∫_0^∞ [I(x, y, r) + I(y, x, r)] dr)^(1/2).

- (a) I(x, y, r) = ∫ max(s − t − r, 0) dν_(x,y) for r ≥ 0.
- (b) d(x, y)² = ∫ (s − t)² dν_(x,y). Lean: `filtrationDist` for d, defined by the formula above, and `filtrationDist_sq_eq_integral`.
- (c) ∫ a² dμ_x = 2∫_0^∞ a·val(x_a) da + 2∫_(−∞)^0 abs(a)·(val(⊤) − val(x_a)) da, which is finite by (5)–(6) of 3.1. Hence m(x) and M(x, y) converge absolutely, M(x, x) = ∫ a² dμ_x, and d(x, y)² = M(x, x) + M(y, y) − 2M(x, y).

Route:

- (a) By 4.3(c), rel(x_a, y_(a−r)) = ν_(x,y){s ≥ a > t + r}. Integrating over a (Tonelli) gives the measure of the lengths max(s − t − r, 0).
- (b) Use ∫_0^∞ max(u − r, 0) dr = max(u, 0)²/2, and the symmetry 4.3(b).
- (c) By the layer-cake formula, ∫_0^∞ a·μ_x[a, ∞) da = ∫ (s⁺)²/2 dμ_x, and similarly on (−∞, 0). Then expand (s − t)² using the marginals.

*Needs:* 3.1, 4.2, 4.3; Mathlib `MeasureTheory.lintegral_prod`, `MeasureTheory.integral_prod`, `MeasureTheory.lintegral_comp_eq_lintegral_meas_le_mul`.

**Checks.**

- d(const_c, const_e)² = val(⊤)·(c − e)², and d(x, shift_c(x))² = c²·val(⊤) by 4.4.
- *Measure algebra.* d(x, y)² = E[(X − Y)²].
- *Two lines.* d(1_(ℓ₁), 1_(ℓ₂))² = 1/2 + 1/2 = 1, which is rd(ℓ₁, ℓ₂) for normalised dimension.

(AAC26, SS/L2Filtrations/StrictMonoGtStep.lean, SS/L2Filtrations/MixedMoment.lean, SS/L2Filtrations/IntOfRealOfNonpos.lean, SS/L2Filtrations/DistIdentity.lean.)

### 5.2 The levelwise L¹ bound

For L² filtrations x, y, ∫ rd(x_a, y_a) da = ∫ abs(s − t) dν_(x,y) ≤ val(⊤)^(1/2)·d(x, y).

Route: rd = rel + rel. Apply 5.1(a) at r = 0 to both orders, then the Cauchy–Schwarz inequality for a measure of mass val(⊤).

*Needs:* 5.1; Mathlib `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`.

**Checks.**

- *Equality.* For x = const_0 and y = const_c both sides equal abs(c)·val(⊤).
- For x = 1_(ℓ₁) and y = 1_(ℓ₂) in K², ∫ rd da = 1 = val(⊤)^(1/2)·d.

(AAC26, SS/L2Filtrations/IntOfRealOfNonpos.lean.)

### 5.3 d is a metric

d is a metric on the set of L² filtrations of L. Lean: `exists_metricSpace_filtrationDist`.

Route:

- *Triangle inequality.* By 1.2(a), rel(x_a, z_(a−r−r′)) ≤ rel(x_a, y_(a−r)) + rel(y_(a−r), z_(a−r−r′)). Integrating over a gives I(x, z, r + r′) ≤ I(x, y, r) + I(y, z, r′).
  - For s, t > 0 with s + t = 1, use the pair (sr, tr), integrate over r > 0, and do the same for (z, y, x). This gives d(x, z)² ≤ d(x, y)²/s + d(y, z)²/t.
  - Take s = d(x, y)/(d(x, y) + d(y, z)) when both distances are positive, and let s → 0 or 1 otherwise.
- *Separation.* If d(x, y) = 0, then ν_(x,y) is carried by the diagonal by 5.1(b). So rel(x_a, y_a) = ν{s ≥ a > t} = 0 and x_a ≤ y_a, and symmetrically.

*Needs:* 1.2, 4.3, 5.1.

**Checks.**

- *The two-weight inequality is sharp.* For val(⊤) = 1, x = const_0, y = const_1 and z = const_2, d(x, z)² = 4 = d(x, y)²/(1/2) + d(y, z)²/(1/2).
- The diagonal case: d(x, x) = 0 because ν_(x,x) lies on the diagonal (4.3(b)).

(AAC26, SS/L2Filtrations/StrictMonoGtStep.lean, SS/L2Filtrations/NormLePow.lean.)

### Examples

Constants and their distances; d² as E[(X − Y)²] in the measure algebra; the two-line configuration of K².

### Dependencies

5.1 uses 3.1, 4.2–4.3 and Mathlib's Tonelli and layer-cake theorems. 5.2 uses 5.1. 5.3 uses 1.2, 4.3 and 5.1.

## Layer 6: Completeness and density

### 6.1 Levelwise convergence along a subsequence

If d(x_n, y) → 0, then along a subsequence rd((x_n)_a, y_a) → 0 for almost every a.

Route: by 5.2 the functions a ↦ rd((x_n)_a, y_a) tend to 0 in L¹(Leb). So a subsequence converges almost everywhere (`MeasureTheory.TendstoInMeasure.exists_seq_tendsto_ae`).

*Needs:* 5.2; Mathlib `MeasureTheory.tendstoInMeasure_of_tendsto_eLpNorm_of_ne_top`, `MeasureTheory.TendstoInMeasure.exists_seq_tendsto_ae`.

**Checks.**

- const_(−1/n) → const_0, with d = val(⊤)^(1/2)/n. At a = 0 the value of const_(−1/n) is ⊥ for every n, while const_0 has value ⊤. So for val(⊤) > 0, where rd(⊥, ⊤) = val(⊤), levelwise convergence fails at a = 0 and holds at every a ≠ 0.

(AAC26, SS/L2Filtrations/TendstoGtAtTop.lean.)

### 6.2 Completeness

The L² filtrations of L form a complete metric space for d. Lean: `completeSpace_and_dense_finite_range`, which states this together with the density of finite-step filtrations of 6.4(a).

Route:

- *Pointwise limits.* Take a sequence with Σ d(u_n, u_(n+1)) < ∞. By 5.2, Σ_n ∫ rd((u_n)_a, (u_(n+1))_a) da < ∞. So for a in a set G of full measure the values are Cauchy in (L, rd), with limits v_a (1.3(c)). The order on L is closed for rd by 1.2(c), so v is decreasing on G.
- *Regularisation.* Put x_a = ⨅_(b<a, b∈G) v_b, which exists by 1.3(d). Then x is decreasing and left-continuous. It agrees with v at every point of G where the monotone function a ↦ val(v_a) is left-continuous, hence almost everywhere.
- *Fatou.* Fatou's lemma, applied to the integrals that define (5), (6) and d, gives (5)–(6) for x and d(u_n, x) → 0. Conditions (3) and (4) follow from (5)–(6), since val(x_a) is monotone and integrable against abs(a) on each half-line.

*Needs:* 1.2, 1.3, 5.1, 5.2; Mathlib `MeasureTheory.lintegral_liminf_le`, `Metric.complete_of_convergent_controlled_sequences`.

**Checks.**

- The dyadic discretisations of an L² filtration form a Cauchy sequence whose limit is the filtration itself (6.4).
- *Constants.* d(const_c, const_e) = abs(c − e)·val(⊤)^(1/2). So when val(⊤) > 0 the constants form a closed copy of ℝ, and when val(⊤) = 0 they all coincide with the one L² filtration (3.1, Checks).

(AAC26, SS/L2Filtrations/StrictMonoGtStep.lean, SS/L2Filtrations/TendstoGtAtTop.lean, SS/L2Filtrations/NormLePow.lean.)

### 6.3 Closed conditions

- (a) The set of pairs (x, y) with x ≤ y is closed.
- (b) If 𝒮 ⊆ L is closed in (L, rd), the set of x with all values in 𝒮 is closed.

Route: take limits x_n → x and y_n → y. By 6.1, along a subsequence the values converge in rd at almost every level. Order and membership in a closed 𝒮 pass to rd-limits (1.2(c)), so they hold at almost every level. They then hold at every level a, because x_a is the rd-limit of x_b as b ↑ a through such levels (1.3(b)).

*Needs:* 1.2, 1.3, 6.1.

**Checks.**

- 𝒮 = {⊥, ⊤} is closed, and its filtrations are the const_c. So the constants form a closed set, matching 6.2.
- *The last step of the route is needed.* x_n = const_(−1/n) ≤ const_0 converges to const_0. For val(⊤) > 0, at a = 0 the values ⊥ of x_n do not converge to the value ⊤ of the limit, so the relation at a = 0 comes from left-continuity, as in the route.

(AAC26, SS/L2Filtrations/IsClosedMembership.lean, SS/L2Filtrations/IsClosedBound.lean.)

### 6.4 Density of finite-step filtrations

- (a) Every L² filtration x is a d-limit of finite-step filtrations whose values are ⊤, ⊥ or values of x. In particular the finite-step filtrations are dense (Lean: `completeSpace_and_dense_finite_range`).
- (b) Let 𝒮 be a dense subset of (L, rd) that is closed under ⊔ and contains ⊥ and ⊤. Then the finite-step filtrations with all values in 𝒮 are dense.

Route:

- (a) Discretise with mesh δ, then truncate at A. This is g∘x for a step map g (3.3). By 4.4 and 5.1(b), d(x, g∘x)² = ∫ (s − g(s))² dμ_x. This tends to 0 as δ → 0 and A → ∞, by dominated convergence with dominating function (abs(s) + 1)².
- (b) Let a finite-step filtration have values S₁ = ⊤ ≥ ⋯ ≥ S_p, followed by ⊥.
  - Choose T_i ∈ 𝒮 near S_i, with T₁ = ⊤, and replace T_i by T_i ⊔ T_(i+1) ⊔ ⋯ ⊔ T_p. The new values are decreasing, lie in 𝒮, and are within Σ_(j≥i) rd(T_j, S_j) of S_i by 1.2(c).
  - For two filtrations equal to ⊤ below −A and to ⊥ above A, d² ≤ 2A·∫ rd da by 5.1(b) and 5.2.

*Needs:* 3.2, 3.3, 4.4, 5.1, 5.2, 1.2; Mathlib `MeasureTheory.tendsto_integral_of_dominated_convergence`.

**Checks.**

- *Uniform variable.* For X uniform on [0, 1] and the discretisation with δ = 1/n and θ = 0, d² = E[(X − ⌊nX⌋/n)²] = 1/(3n²).
- *Dyadic sets.* In the measure algebra of Lebesgue measure on [0, 1], 𝒮 = finite unions of dyadic intervals is dense, closed under ⊔, and contains ⊥ and ⊤.

(AAC26, SS/L2Filtrations/IntOfRealOfNonpos.lean, SS/FiniteMassSystems/LowStepFtopData.lean.)

### Examples

Constants converging to a constant; dyadic discretisations of a uniform variable; dyadic sets as a dense family in the Lebesgue measure algebra.

### Dependencies

6.1 uses 5.2. 6.2 uses 1.2–1.3 and 5.1–5.2. 6.3 uses 6.1. 6.4 uses 3.2–3.3, 4.4, 5.1–5.2 and 1.2.

## Layer 7: Convolution

### 7.1 The sup-convolution and its measure

For L² filtrations x, y of L, the convolution is

(x ∗ y)_c = ⨅_(c′<c) ⨆_b (x_b ⊓ y_(c′−b)).

It is an L² filtration. Its rank measure μ_(x∗y) is the image of ν_(x,y) under (s, t) ↦ s + t, and ν_(x, x∗y) is the image of ν_(x,y) under (s, t) ↦ (s, s + t). Lean: `supConv` and `isSquareIntegrableFiltration_supConv`.

Route:

- *Quadrant unions.* For c ∈ ℝ put n_c = ⨆ {x_b ⊓ y_(c′) : b, c′ ∈ ℚ, b + c′ > c}. The set {s + t > c} is the union of the quadrants Q(b, c′) over such rational pairs.
- *Finite unions.* Adjoin a least index to the index set of y, at which y is ⊤. Then x_a is itself a term of the form of 2.2, and x_a ⊓ E(D) is again such a join. Then 2.2 makes U ↦ ⨆_(Q(b,c′) ⊆ U) x_b ⊓ y_(c′) a lattice homomorphism on finite unions of quadrants.
  - The functions U ↦ val(x_a ⊓ ⨆ …) and U ↦ ν_(x,y)({s ≥ a} ∩ U) are both modular on these unions, and they agree on single quadrants by 4.2.
  - By induction on the number of quadrants, they agree on all finite unions.
- *Countable unions.* Increasing limits, by 1.3(b) and continuity of ν, give ν_(x,y)({s ≥ a, s + t > c}) = val(x_a ⊓ n_c).
- *Regularisation.* Write N_c = ⨆_b (x_b ⊓ y_(c−b)). Then n_c ≤ N_c ≤ n_(c″) for every c″ < c, so (x ∗ y)_c = ⨅_(c′<c) n_(c′). Codirected meets (1.3(b)) give ν_(x,y)({s ≥ a, s + t ≥ c}) = val(x_a ⊓ (x ∗ y)_c).
- *Filtration axioms.* At a = −∞ this shows that val((x ∗ y)_c) = ν_(x,y){s + t ≥ c}. Monotonicity and left-continuity are built into the formula. Conditions (3) and (4) follow from the limits of val and (ii). Conditions (5)–(6) follow from ∫ (s + t)² dν_(x,y) < ∞ (5.1(c)).
- *Identification.* Uniqueness (4.2) identifies ν_(x, x∗y), and its second marginal is μ_(x∗y).

*Needs:* 1.3, 2.2, 3.1, 4.2, 4.3, 5.1.

**Checks.**

- *Measure algebra.* x ∗ y is the filtration of X + Y, whose law is the image of the joint law of (X, Y) under addition.
- *Two lines.* For x = 1_(ℓ₁) and y = 1_(ℓ₂) in K² with normalised dimension, ν = (δ_(1,0) + δ_(0,1))/2, so x ∗ y = const_1. Directly:
  - for c′ < 1 the join contains x_0 ⊓ y_(c′) ⊇ ℓ₂ and x_1 ⊓ y_(c′−1) = ℓ₁, hence equals K²;
  - for c′ > 1 every term is 0.

  Similarly 1_ℓ ∗ 1_ℓ = 2·1_ℓ.
- *The left-regularisation is needed.* Take X uniform on [0, 1] and Y = −X. Then N_0 is the measure-algebra join of the null classes [X = b], which is ⊥. But (x ∗ y)_0 = ⊤, the class of {X + Y ≥ 0}.

(AAC26, SS/L2Filtrations/CompStep.lean, SS/L2Filtrations/IsClosedMembership.lean, SS/L2Filtrations/JointRankMeasure.lean.)

### 7.2 Laws of convolution

For L² filtrations x, x′, y, y′ of L:

- (a) x ∗ y = y ∗ x, and x ∗ const_c = shift_c(x).
- (b) m(x ∗ y) = m(x) + m(y) and m(shift_c(x)) = m(x) + c·val(⊤).
- (c) M(x ∗ y, x ∗ y) = M(x, x) + M(y, y) + 2M(x, y) and M(x, x ∗ y) = M(x, x) + M(x, y).
- (d) *Centring.* If val(⊤) > 0, then shift_(−m(y)/val(⊤))(y) has first moment 0. The shift by −m(y) has first moment m(y)·(1 − val(⊤)); for total rank 1 it is the centred filtration.
- (e) *Monotonicity.* x ≤ x′ and y ≤ y′ imply x ∗ y ≤ x′ ∗ y′.

Route:

- (a) Commutativity is the substitution b ↦ c′ − b. In (x ∗ const_c)_a, the inner join for c′ < a is over b ≥ c′ − c and equals x_(c′−c). Left-continuity then gives ⨅_(c′<a) x_(c′−c) = x_(a−c), which is shift_c(x)_a.
- (b) and (c) follow from 7.1 by integrating s + t and its squares against ν_(x,y), with the marginals of 4.3(a). The constants come from μ_(const_c) = val(⊤)·δ_c.
- (d) Apply (b).
- (e) The formula is monotone in each argument.

*Needs:* 3.2, 4.3, 5.1, 7.1.

**Checks.**

- *Two lines.* m(1_(ℓ₁) ∗ 1_(ℓ₂)) = 1 = 1/2 + 1/2. Also M(x ∗ y, x ∗ y) = 1 = 1/2 + 1/2 + 2·0.
- *Centring at total rank 2.* For val(⊤) = 2 and y = const_1, m(y) = 2. The shift by −m(y)/val(⊤) = −1 gives const_0 with m = 0. The shift by −m(y) gives const_(−1), with m = −2 = 2·(1 − 2).

(AAC26, SS/L2Filtrations/CompStep.lean, SS/L2Filtrations/MulMemOfReal.lean, SS/L2Filtrations/AddIdentity.lean, SS/L2Filtrations/MixedMoment.lean, SS/L2Filtrations/JointRankMeasure.lean.)

### Examples

Sums of random variables; the two-line configuration, whose convolution is const_1; the X, −X pair as the reason for the left-regularisation.

### Dependencies

7.1 uses 1.3, 2.2, 3.1, 4.2–4.3 and 5.1. 7.2 uses 7.1, 3.2, 4.3 and 5.1.

## Layer 8: Integrated degrees

For deg : L → ℝ and an L² filtration z, the integrated degree is ID_deg(z) = ∫_(a>0) deg(z_a) da + ∫_(a≤0) (deg(z_a) − deg(⊤)) da, when both integrals converge. Lean: `degreeIntegral`.

### 8.1 Pairings with one-step filtrations

For L² filtrations x, z and S, T ∈ L:

- (a) *Supermodularity.* M(z, 1_(S⊔T)) + M(z, 1_(S⊓T)) ≥ M(z, 1_S) + M(z, 1_T).
- (b) *Layer-cake identities.* M(1_S, x) = ∫ (val(S ⊓ x_a) − [a ≤ 0]·val(S)) da, and M(1_⊤, x) = m(x). Moreover M(z, x) = ID_deg(z) for deg(S) = M(1_S, x).
- (c) d(1_S, 1_T)² = rd(S, T), and abs(M(1_S, x) − M(1_T, x)) ≤ M(x, x)^(1/2)·rd(S, T)^(1/2).
- (d) x ≤ y implies M(1_S, x) ≤ M(1_S, y). If x ≤ y and m(y) ≤ m(x), then x = y.

Route:

- (a) In a modular lattice with modular val, (u ⊓ S) ⊔ (u ⊓ T) ≤ u ⊓ (S ⊔ T), and the two elements u ⊓ S and u ⊓ T meet in u ⊓ S ⊓ T. So val(u ⊓ S) + val(u ⊓ T) ≤ val(u ⊓ (S ⊔ T)) + val(u ⊓ S ⊓ T). Integrate over u = z_a in the formula of (b) with the roles of x and z exchanged; the term [a ≤ 0]·val(S) is modular in S.
- (b) ν_(1_S, x) restricted to {s = 1} is the slice measure σ_(x,S) of 4.3(e), so M(1_S, x) = ∫ t dσ_(x,S). The formula is the layer-cake identity for this measure. For M(z, x), write s = ∫_0^s da, use Fubini, and identify ∫ [s ≥ a]·t dν_(z,x) with M(1_(z_a), x).
- (c) The squared distance counts the mass of ν_(1_S,1_T) at (1, 0) and (0, 1), which is rel(S, T) + rel(T, S). For the bound: σ_(x,S) − σ_(x,T) has total variation at most σ_(x,S⊔T) − σ_(x,S⊓T), a measure of mass rd(S, T) below μ_x. Then apply Cauchy–Schwarz.
- (d) The first claim is the formula (b). For the second, m(y) − m(x) = ∫ (val(y_a) − val(x_a)) da has a nonnegative integrand. So val(y_a) = val(x_a) almost everywhere, x_a = y_a there by (ii), and everywhere by left-continuity.

*Needs:* 1.1, 3.2, 4.3, 5.1; Mathlib `MeasureTheory.integral_prod`.

**Checks.**

- *Two lines.* With normalised dimension, M(1_(ℓ₁), 1_(ℓ₁)) = 1/2 and M(1_(ℓ₁), 1_(ℓ₂)) = 0. For S = ℓ₁ and T = ℓ₂, M(1_(ℓ₁), 1_(K²)) + M(1_(ℓ₁), 1_0) = 1/2 + 0 ≥ 1/2 + 0.
- *Strict supermodularity.* With z = 1_(ℓ₃), both M(z, 1_(ℓ₁)) and M(z, 1_(ℓ₂)) are 0, while M(z, 1_(K²)) = m(z) = 1/2. So (a) can be strict.
- *Distance.* d(1_(ℓ₁), 1_(ℓ₂))² = 1 = rd(ℓ₁, ℓ₂).

(AAC26, SS/FiniteMassSystems/ShiftIsCompl.lean, SS/L2Filtrations/ProdIdentity.lean, SS/L2Filtrations/MixedMoment.lean, SS/L2Filtrations/DegIdentityTopIdentityGt.lean.)

### 8.2 Superadditivity of integrated degrees

Let P be a sublattice of L, and deg : L → ℝ supermodular on P with deg(⊥) = 0. Let x and y be finite-step filtrations with all values in P. Then x ∗ y has all values in P, and ID_deg(x) + ID_deg(y) ≤ ID_deg(x ∗ y). No hypothesis that P contains ⊥ and ⊤ is needed: the values of a finite-step filtration include ⊤ and ⊥, so they lie in P whenever all values do. Lean: `degreeIntegral_add_le`.

Route:

- *The grid.* Let x have levels β₁ < ⋯ < β_p with values x_(β_i), and y levels γ₁ < ⋯ < γ_q, with x_(β₁) = y_(γ₁) = ⊤. On the grid {1, …, p} × {1, …, q} with componentwise order, put F(D) = ⨆_((i,j)∈D) x_(β_i) ⊓ y_(γ_j) for upper sets D.
  - By 2.2, F is a lattice homomorphism from upper sets to L, with values in P. So g = deg∘F is supermodular, with g(∅) = 0.
  - The level sets {β ≥ c}, {γ ≥ c} and {β + γ ≥ c} of the grid functions (i, j) ↦ β_i, γ_j and β_i + γ_j are upper sets. F sends them to x_c, y_c and, by 7.1, to (x ∗ y)_c.
- *Weights.* List the grid points r₁, r₂, … in order of decreasing β + γ. Since β and γ are strictly increasing, every initial segment D_k is an upper set and every level set of β + γ is an initial segment. Put w(r_k) = g(D_k) − g(D_(k−1)).
- *Comparison.* For every upper set D, supermodularity applied to D ∩ D_k and D_(k−1) gives g(D) ≤ Σ_(r∈D) w(r), with equality on the D_k. Writing ID_deg as an integral over level sets, this gives ID_deg(x) ≤ Σ_r w(r)·β(r) and ID_deg(y) ≤ Σ_r w(r)·γ(r), and equality ID_deg(x ∗ y) = Σ_r w(r)·(β(r) + γ(r)).

*Needs:* 2.2, 3.2, 7.1.

**Checks.**

- *Modular degree.* With deg = val, ID_val = m is additive (7.2(b)), and the inequality is an equality.
- *Supermodularity is needed.* Take deg(S) = −val(S)² on the subspaces of K² with normalised dimension, which is not supermodular: deg(ℓ₁) + deg(ℓ₂) = −1/2 > −1 = deg(K²) + deg(0). Then ID(1_(ℓ₁)) + ID(1_(ℓ₂)) = −1/2, while ID(1_(ℓ₁) ∗ 1_(ℓ₂)) = ID(const_1) = −1.
- *deg(⊥) = 0 is needed.* For deg ≡ 1, ID_deg(x) = ∫_(a>0) 1 da diverges.

(AAC26, SS/L2Filtrations/FramePre.lean, SS/L2Filtrations/DisjointUnion.lean, SS/L2Filtrations/IsClosedMembership.lean.) Comparison only: for set functions on all subsets of a finite set, the same marginal-vector argument places the marginal vector of an order in the base polytope (MatroidOptimization 4.2–4.3) and in the core of a convex game (CooperativeGames 2.3). Here it runs on the upper sets of a product of two chains, the only sets on which g is defined.

### 8.3 Superadditivity of the mixed moment

For finite-step filtrations x, y and every L² filtration z, M(z, x) + M(z, y) ≤ M(z, x ∗ y). Lean: `integral_mul_add_integral_mul_le`, with each M(z, ·) the integral of st against a joint rank measure.

Route: apply 8.2 with P = L and deg(S) = M(z, 1_S). This deg is supermodular by 8.1(a), and deg(⊥) = M(z, const_0) = 0. By 8.1(b) and the symmetry of M, M(z, w) = ID_deg(w) for every w.

*Needs:* 8.1, 8.2, 7.1.

**Checks.**

- *Two lines.* For z = 1_(ℓ₁), x = 1_(ℓ₁) and y = 1_(ℓ₂): 1/2 + 0 ≤ M(z, const_1) = 1/2, an equality. For z = 1_(ℓ₃): 0 + 0 < 1/2.

(AAC26, SS/L2Filtrations/MixedMoment.lean, SS/L2Filtrations/DegIdentityTopIdentityGt.lean.)

### Examples

One-step filtrations of the lines of K² and their pairings; the non-supermodular degree −val²; the modular degree val.

### Dependencies

8.1 uses 1.1, 3.2, 4.3 and 5.1. 8.2 uses 2.2, 3.2 and 7.1. 8.3 uses 8.1–8.2 and 7.1.

## Layer 9: Submodule systems

### 9.1 Submodule systems

Let R be a commutative ring. A submodule system over R is an R-module W together with, for every finite type ι, a set Sub(ι) of submodules of W^ι, the distinguished subspaces. For all finite ι, κ, the sets must satisfy:

- 0 ∈ Sub(ι);
- A, B ∈ Sub(ι) imply A ∩ B ∈ Sub(ι) and A + B ∈ Sub(ι);
- for every κ × ι matrix t over R, A ∈ Sub(ι) implies tA ∈ Sub(κ), and B ∈ Sub(κ) implies t⁻¹B ∈ Sub(ι).

Then W^ι ∈ Sub(ι), as the preimage of 0 under the zero matrix, and Sub(ι) is a bounded sublattice of the submodules of W^ι. Lean: `IsSubmoduleSystem`, and `distLattice` for Sub(ι) as a sublattice, bounded by 0 and W^ι.

*Needs:* Mathlib `Submodule`, `Submodule.map`, `Submodule.comap`, `LinearMap.pi`, `LinearMap.proj`, `Matrix`.

**Checks.**

- For a field K, W = K with every subspace of every K^ι distinguished is a submodule system. For W = 0, every family is trivial.
- *Closure under images is strong.* If Sub(1) contains K, then Sub(2) contains every line K·(v₁, v₂), as the image of K under the column (v₁, v₂). So Sub(1) = {0, K} together with Sub(2) = {0, K², diagonal} is not a submodule system.
- *Commutativity is used.* Over the quaternions, x ↦ i·x is not linear for the left module structure, since j·(i·x) ≠ i·(j·x). The matrix action is linear only for central entries.

(AAC26, SS/MeasuredSystems/MatrixActionAndDirectSum.lean, SS/MeasuredSystems/SystemsOfSubmodules.lean.)

### 9.2 Constructions inside a submodule system

For A ∈ Sub(ι), B ∈ Sub(κ), A_j ∈ Sub(ι) (j ∈ J), U ∈ Sub(1), v ∈ R^ι, S ∈ Sub(ι) and T ∈ Sub(κ), the following are distinguished:

- the direct sum A ⊕ B ∈ Sub(ι ⊕ κ);
- the product ∏_j A_j ∈ Sub(ι × J), of the x with (x(i, j))_i ∈ A_j for every j;
- the power U^ι ∈ Sub(ι);
- the column image v·U = {(v_i·w)_i : w ∈ U} ∈ Sub(ι);
- the rectangle product S ⊠ T ∈ Sub(ι × κ), of the arrays all of whose columns lie in S and all of whose rows lie in T.

Route: each is an image or a preimage under coordinate matrices, or an intersection of such. A ⊕ B and ∏_j A_j are intersections of preimages under restrictions, and U^ι is the case A_j = U with ι = 1. v·U is the image of U under the column v. S ⊠ T is the intersection of the preimages of S and T under the maps that read off each column and each row.

*Needs:* 9.1; Mathlib `Submodule.pi`.

**Checks.**

- *Rectangle products.* For S = T = K·(1, 1) ⊆ K², S ⊠ T consists of the arrays [[a, a], [a, a]] and has dimension 1 = 1·1. For S = K² and T = K·(1, 1) it consists of the arrays [[a, a], [b, b]] and has dimension 2 = 2·1.
- *Column images.* In the field system, v·K for v = (1, 2) is the line K·(1, 2), and K^ι is the power of U = K.

(AAC26, SS/MeasuredSystems/MatrixActionAndDirectSum.lean for direct sums, SS/MeasuredSystems/SystemsOfSubmodules.lean for products, powers and column images, P/Framework/GaussianModelRealization/GaussianModels/BinaryGaussianModel.lean for rectangle products.)

### 9.3 Morphisms, actions and congruence preorders

- A morphism M → N of submodule systems over R is a family of bounded-lattice homomorphisms Sub_M(ι) → Sub_N(ι) commuting with A ↦ tA and B ↦ t⁻¹B for every matrix t. No map of modules is part of it. A morphism is surjective (injective) when every component is.
- An action of a group G on M is a homomorphism from G to the automorphisms of M.
- A congruence preorder on M is a family of preorders ≼ on the Sub(ι) such that:
  - each contains inclusion;
  - each is preserved by A ↦ A ∩ C and A ↦ A + C;
  - together they are preserved by images and preimages under matrices.

The kernel preorder of a morphism φ, A ≼ B exactly when φA ⊆ φB, is a congruence preorder. Lean: `IsSystemHom` and `IsCongruencePreorder`.

*Needs:* 9.1; Mathlib `BoundedLatticeHom`.

**Checks.**

- *Induced morphisms.* An R-linear automorphism g of W such that g^ι maps Sub(ι) onto itself for every ι induces an automorphism A ↦ g^ι(A), since g^ι commutes with every matrix action.
- *Relative size zero.* The relation rel(A, B) = 0 of a measured system is a congruence preorder (10.1).

(AAC26, SS/MeasuredSystems/SystemsOfSubmodules.lean, SS/MeasuredSystems/SurjectiveIff.lean, SS/MeasuredSystems/Congr.lean.)

### 9.4 Generated families and their normal form

For a set 𝒰 of one-coordinate distinguished subspaces, the family generated by 𝒰 is the least family of distinguished subspaces that contains 𝒰 in one coordinate and 0, and is closed under intersection, sum, images and preimages. It is itself a submodule system on W.

- (a) *Normal form.* Every member of it in W^ι is p(∏_(j∈J) U_j ∩ ker k) for a finite J, U_j ∈ 𝒰 ∪ {W}, a matrix k with source W^J and a ι × J matrix p.
- (b) *The least submodule system.* The family generated by ∅ is the least submodule system on W. Its members in W^ι are the sets {x ∈ W^ι : a·x + b·y = 0 for some y ∈ W^J} with matrices a, b over R. These are the subgroups definable without parameters by positive primitive formulas, and no model theory is needed to state this.

Route:

- (a) The expressions contain 𝒰 (J = 1, p = 1, k = 0) and 0 (p = 0), and they are closed under images (compose p). They are closed under preimages, intersections and sums by adjoining coordinates:
  - t⁻¹(p(X ∩ ker k)) is the projection to the x-coordinates of the pairs (x, y) with y ∈ X, k·y = 0 and t·x = p·y, the x-coordinates carrying U = W;
  - an intersection is the image of the pairs (y, y′) with p·y = p′·y′;
  - a sum is the image of the direct sum under (y, y′) ↦ p·y + p′·y′.
- (b) Take 𝒰 = ∅ in (a). Then p(ker k) = {x : x = p·y and k·y = 0 for some y}, which has the stated form. Conversely, {x : a·x + b·y = 0 for some y} is the projection of the kernel of the block matrix (a b).

*Needs:* 9.1, 9.2.

**Checks.**

- *ℤ/4.* For W = ℤ/4 over ℤ, the least system has Sub(1) = {0, {0, 2}, W}: 2W = W[2] = {0, 2}. These are all subgroups of W.
- *A subgroup outside the least system.* For W = ℤ/2 × ℤ/4, the subgroup ℤ/2 × 0 is not in the least system. The automorphism (a, b) ↦ (a, b + 2a) preserves every member of the least system, but it moves (1, 0) to (1, 2).

(AAC26, SS/MeasuredSystems/SystemsOfSubmodules.lean for the inductively generated family, SS/MeasuredSystems/SizeBound.lean for the normal form (a); the description (b) of the least system is this roadmap's.)

### Examples

Fields with all subspaces distinguished; the least submodule systems of ℤ/4 and of ℤ/2 × ℤ/4; rectangle products of lines in K²; automorphisms that preserve the distinguished subspaces.

### Dependencies

9.1 uses Mathlib's submodules and the matrix action of the Conventions. 9.2–9.3 use 9.1. 9.4 uses 9.1–9.2.

## Layer 10: Measured and finite-mass systems

### 10.1 Measured systems

A measured submodule system is a submodule system with, for every finite ι, a function rel : Sub(ι) × Sub(ι) → [0, ∞] satisfying four axioms. For A, B, C ∈ Sub(ι), a κ × ι matrix t and D ∈ Sub(κ):

- (i) A ⊆ B implies rel(A, B) = 0;
- (ii) rel(A, A ∩ B) = rel(A, B);
- (iii) C ⊆ B ⊆ A implies rel(A, C) = rel(A, B) + rel(B, C);
- (iv) rel(tA + D, D) = rel(A, t⁻¹D).

Three further properties are defined.

- The system is *complete* if every increasing sequence (A_n) in Sub(ι) with sup_n rel(A_n, A₀) < ∞ has some B ∈ Sub(ι) with rel(A_n, B) = 0 for all n and rel(B, A_n) → 0, and dually for decreasing sequences with sup_n rel(A₀, A_n) < ∞.
- It is *strict* if rel(A, B) = 0 implies A ⊆ B.
- A *finite-mass system* is a complete, strict measured system with rel(W, 0) < ∞ in one coordinate. Its rank is rank(A) = rel(A, 0), and its mass is rank(W).

Lean: `IsMeasuredSystem` and `IsFiniteMassSystem`.

In every measured system, for A, B, C ∈ Sub(ι), a κ × ι matrix t and A′, B′ ∈ Sub(κ):

- rel(A, B) is increasing in A and decreasing in B;
- rel(A, C) ≤ rel(A, B) + rel(B, C);
- rel(A ∩ C, B ∩ C) ≤ rel(A, B) and rel(A + C, B + C) ≤ rel(A, B);
- rel(tA, tB) ≤ rel(A, B) and rel(t⁻¹A′, t⁻¹B′) ≤ rel(A′, B′).

In particular, rel(A, B) = 0 is a congruence preorder (9.3).

In a strict complete measured system, each Sub(ι) is a complete extended metric space for δ(A, B) = rel(A, B) + rel(B, A), whose values lie in [0, ∞].

Route:

- (iv) with t the identity gives rel(A, B) = rel(A + B, B), and (iii) makes rel(X, B) increasing in X ⊇ B. This gives monotonicity in the first argument. Monotonicity in the second follows from (ii), and from (iii) applied to A ∩ B ⊆ A ∩ B″ ⊆ A.
- *Triangle.* rel(A, C) = rel(A + C, C) ≤ rel(A + B + C, C) = rel(A + B + C, B + C) + rel(B + C, C) ≤ rel(A, B) + rel(B, C).
- *Contractions.* rel(A ∩ C, B ∩ C) = rel(A ∩ C, B) and rel(A + C, B + C) = rel(A, B + C). Also rel(tA, tB) = rel(A, t⁻¹(tB)), and rel(t⁻¹A′, t⁻¹B′) = rel(t(t⁻¹A′) + B′, B′).
- *Metric completeness.* δ is symmetric, satisfies the triangle inequality, and vanishes only on the diagonal by strictness. Take a δ-Cauchy sequence and a subsequence (u_n) with Σ_n δ(u_n, u_(n+1)) < ∞. For each N the partial sums J_k = u_N + ⋯ + u_(N+k) satisfy rel(J_(k+1), J_k) = rel(u_(N+k+1), J_k) ≤ rel(u_(N+k+1), u_(N+k)), by (iv) with t the identity and monotonicity. So (iii) bounds rel(J_k, u_N) by Σ_(j≥N) δ(u_j, u_(j+1)), and completeness gives v_N with J_k ⊆ v_N for all k (by strictness) and rel(v_N, J_k) → 0. Then v_N is the least upper bound of the J_k, δ(u_N, v_N) ≤ Σ_(j≥N) δ(u_j, u_(j+1)), and the v_N decrease with sup_N rel(v_0, v_N) < ∞. Completeness for this decreasing sequence gives w ⊆ v_N with rel(v_N, w) → 0, so δ(u_N, w) → 0 and the Cauchy sequence converges to w. This is the argument of 1.3(c), with rel in place of differences of val.

Every step is an identity, or an inequality in [0, ∞] that uses no subtraction.

*Needs:* 9.1, 9.3; Mathlib `ENNReal`, `EMetricSpace`, `CompleteSpace`.

**Checks.**

- *Fields.* For a field K with all subspaces distinguished, rel(A, B) = dim(A/(A ∩ B)) gives a finite-mass system of mass 1. For (iv), a ↦ t·a + D maps A onto (tA + D)/D with kernel A ∩ t⁻¹D.
- *Infinite mass.* For W = K[x] with all subspaces and the same rel, (i)–(iv) hold but rel(W, 0) = ∞.
- *Strictness is a condition.* rel ≡ 0 satisfies (i)–(iv) and is complete, but it is not strict unless W = 0.

(AAC26, SS/MeasuredSystems/MeasuredSubmoduleSystem.lean, SS/MeasuredSystems/RelIdentity.lean, SS/MeasuredSystems/Congr.lean.) Classical comparison: bivariant Sylvester rank functions (Li21, Definition 3.1, Theorem 3.3). Axiom (iv) is the isomorphism A/(A ∩ t⁻¹D) ≅ (tA + D)/D.

### 10.2 The rank of a finite-mass system

In a finite-mass system, rank is finite, strictly monotone and modular, and the following hold:

- rank(W^ι) = card(ι)·mass;
- rank–nullity, rank(A) = rank(tA) + rank(A ∩ ker t). It holds in every measured system, with values in [0, ∞], as rel(A, 0) = rel(tA, 0) + rel(A ∩ ker t, 0) for distinguished A and every matrix t; finite mass is only what makes the three terms real;
- rank(A ⊕ B) = rank(A) + rank(B) and rank(∏_j A_j) = Σ_j rank(A_j);
- rank(U^ι) = card(ι)·rank(U);
- A ↦ tA and B ↦ t⁻¹B do not increase rank distance;
- rel(A, B) = rank(A) − rank(A ∩ B).

Route:

- *Modularity.* (iv) with t the identity, and (ii), give rel(A + D, D) = rel(A, A ∩ D). Combined with (iii) for 0 ⊆ D ⊆ A + D and for 0 ⊆ A ∩ D ⊆ A, this gives modularity.
- *Rank–nullity.* (iv) with D = 0 gives rel(tA, 0) = rel(A, ker t), which is rel(A, A ∩ ker t) by (ii). Then (iii) for 0 ⊆ A ∩ ker t ⊆ A gives the sum. Completeness, strictness and finite mass are not used.
- *Strict monotonicity* is strictness.
- *Card formulas.* They follow from rank–nullity for coordinate projections, by induction on card(ι). Finiteness follows from them.
- *Rank distance.* This is the last two inequalities of 10.1.

*Needs:* 10.1, 9.2.

**Checks.**

- *Rank–nullity in characteristic 2.* Over a field with ι = 2, A = K·(1, 1) and t = (1 1), rank–nullity reads 1 = 1 + 0 when char K ≠ 2, since tA = K and A ∩ ker t = 0. When char K = 2, it reads 1 = 0 + 1, since tA = 0 and A ∩ ker t = A.
- rank(K^3) = 3 for the field system, of mass 1.

(AAC26, SS/MeasuredSystems/OverValuationCondition.lean, SS/MeasuredSystems/FiniteMassSubmoduleSystemSub.lean, SS/LatticeSystemsAndDegrees/Length.lean.)

### 10.3 Distinguished lattices as continuous rank lattices

In a finite-mass system, each Sub(ι) with val = rank is a continuous rank lattice of total rank card(ι)·mass, and its rel is the relative size. Images A ↦ tA commute with arbitrary joins in these lattices, and preimages B ↦ t⁻¹B with arbitrary meets. Lean: `IsFiniteMassSystem.isContinuousRankLattice`, for the first sentence: the continuous rank lattice, its total rank (10.2), and rel(A, B) = rank(A) − rank(A ∩ B).

Route:

- Condition (i) of 1.1 is modularity (10.2) and (ii) is strict monotonicity. Conditions (iii) and (iv) are completeness, since for nested elements rel is a difference of ranks.
- Joins and meets: tA ⊆ B exactly when A ⊆ t⁻¹B, and these lattices are complete by 1.3(d). A left adjoint between complete lattices preserves joins, and a right adjoint preserves meets.

Arbitrary joins in Sub(ι) are rank-distance limits of finite sums, not sums of submodules.

*Needs:* 1.1, 1.3, 10.2; Mathlib `GaloisConnection`.

**Checks.**

- *Finite length.* For W of finite length over any commutative ring, with all submodules of all W^ι distinguished and rel(A, B) the length of A/(A ∩ B), the system is finite-mass of mass length(W). Its lattices are those of 1.4(a).
- *Powers.* For a finite-mass system, U ↦ U^ι from Sub(1) to Sub(ι) is monotone and preserves ⊤ and ⊥, and multiplies rank increments by card(ι). By 3.4, a ↦ (x_a)^ι is an L² filtration of Sub(ι) for every L² filtration x of Sub(1).

(AAC26, SS/MeasuredSystems/FiniteMassSubmoduleSystemSub.lean, SS/MeasuredSystems/OverValuationCondition.lean.)

### Examples

Fields with dimension; modules of finite length with length; K[x] as a measured system of infinite mass; the relative size 0 as a complete, non-strict system; power filtrations a ↦ (x_a)^ι.

### Dependencies

10.1 uses 9.1 and 9.3. 10.2 uses 10.1 and 9.2. 10.3 uses 10.2 and Layer 1, and its Check uses 3.4.

## Layer 11: Quotients, ultraproducts and completions

### 11.1 Realising a family of submodules

Let M be a submodule system over R and F an R-module. Let ψ_ι : Sub_M(ι) → (submodules of F^ι) be maps such that, for all A, B ∈ Sub_M(ι), matrices t and suitable B′:

- ψ(A ∩ B) = ψ(A) ∩ ψ(B);
- ψ(t⁻¹B′) = t⁻¹ψ(B′);
- ψ(tA) ⊆ tψ(A) + ψ(0).

Put K = ψ₁(0) ⊆ F. Then the following hold.

- The images φ(A) of the ψ(A) in (F/K)^ι are the distinguished subspaces of a submodule system N with module F/K.
- φ is a surjective morphism M → N.
- φ(A) ⊆ φ(B) exactly when ψ(A) ⊆ ψ(B).

Route:

- *The kernel.* ψ is monotone. Since 0 in W^ι is the intersection of the preimages of 0 under the coordinate maps, ψ(0) = K^ι, which lies in every ψ(A). Also ψ(W^ι) = F^ι, since W^ι is the preimage of 0 under the zero matrix.
- *Images.* A ⊆ t⁻¹(tA) gives tψ(A) ⊆ ψ(tA), so ψ(tA) = tψ(A) + K^κ.
- *Sums.* A + B is the image of A ⊕ B under the sum matrix, and ψ(A ⊕ B) = ψ(A) ⊕ ψ(B). So ψ(A + B) = ψ(A) + ψ(B) + K^ι.
- Passing to the quotient by K^ι preserves these identities, and inclusions between submodules containing K^ι.

*Needs:* 9.1–9.3; Mathlib `Submodule.mkQ`, `Submodule.map`, `Submodule.comap`.

**Checks.**

- *Identity.* For F = W and ψ the inclusion, K = 0, and N = M with φ the identity.
- *A degenerate case.* For ψ constantly F^ι, K = F, the quotient module is 0, and φ is the morphism onto the zero system.

(AAC26, SS/MeasuredSystems/SubApp.lean.)

### 11.2 Congruence quotients

For every congruence preorder ≼ on a submodule system M, there are a submodule system N and a surjective morphism φ : M → N with φ(A) ⊆ φ(B) exactly when A ≼ B. Lean: `exists_surjective_isSystemHom`, with the module of N in the universe of R and W.

Route, as an outline. By 11.1 it suffices to build a module F and maps ψ with the three properties of 11.1 and with ψ(A) ⊆ ψ(B) exactly when A ≼ B.

- *Witnesses.* F is the free R-module on a set X of formal witnesses, defined inductively. A witness records a finite tuple of earlier witnesses, a distinguished subspace T in n + m coordinates, and the index of one of m fresh coordinates. Each witness has a depth.
- *Constraints.* A finite set of witnesses with the same data is a constraint. It asserts that the earlier witnesses and the fresh ones together lie in T, and it presupposes that the earlier ones lie in the projection of T. A finite set of constraints is admissible if the presupposition of each constraint is ≼-entailed by the assertions of constraints of smaller depth. Entailment is computed in M by pulling distinguished subspaces back along the evaluation of witnesses.
- *The maps.* ψ(S) is the set of vectors v ∈ F^ι for which some admissible set of constraints ≼-entails that v lies in S.
- *Easy properties.* Intersections, preimages and the image bound follow from the compatibility of ≼ with intersections, sums, images and preimages.
- *The reflection.* The difficult step is the reverse direction: ψ(A) ⊆ ψ(B) implies A ≼ B. Introduce one constraint of depth 0 whose fresh witnesses form a generic point of A. If the resulting vector lies in ψ(B), an admissible set of constraints entails it. An elimination lemma then removes, one at a time, every constraint of maximal depth whose fresh witnesses do not occur in the conclusion. It uses that ≼ is preserved by images, the existential projection of the fresh coordinates. The process ends at A ≼ B.

The elimination is an induction on depth (AAC26, SS/MeasuredSystems/DepthConj.lean, SS/MeasuredSystems/ElimInr.lean). Those files prove the statement for every commutative ring in the lowest universe and every congruence preorder, with witnesses built from finite tuples and no countability assumption, and with the module of N in the universe of W; the universe generality of the Lean statement (R in any universe, the module of N in the larger of the universes of R and W) is this roadmap's, and the free module on witnesses gives it.

*Needs:* 9.1–9.4, 11.1; Mathlib `Finsupp`.

**Checks.**

- *Kernel preorders.* For the kernel preorder of a surjective morphism ψ : M → P, the quotient N is isomorphic to P.
- *Inclusion.* For ≼ equal to inclusion, φ is injective, and N realises the lattices of M.
- *Everything.* For ≼ the total preorder, N is the zero system.

(AAC26, SS/MeasuredSystems/SurjectiveIff.lean, SS/MeasuredSystems/DepthConj.lean, SS/MeasuredSystems/ElimInr.lean, SS/MeasuredSystems/SubApp.lean.)

### 11.3 Separation

Every complete measured system M has a surjective morphism φ onto a strict complete measured system N with rel_N(φA, φB) = rel_M(A, B).

Route:

- Apply 11.2 to the congruence preorder rel(A, B) = 0 (10.1). Then rel_N(φA, φB) = rel_M(A, B) is well defined, by the triangle inequality of 10.1.
- N is strict by construction, and complete because M is.

*Needs:* 10.1, 11.2.

**Checks.**

- For rel ≡ 0, N is the zero system.
- For a strict system, φ is an isomorphism.

(AAC26, SS/MeasuredSystems/Congr.lean.)

### 11.4 Ultraproducts of continuous rank lattices

Let (L_i) be continuous rank lattices and 𝒰 an ultrafilter on the index set, such that the total ranks are bounded on a member of 𝒰. On ∏_i L_i put a ~ b when lim_𝒰 rd(a_i, b_i) = 0. Then ∏_i L_i/~, with the coordinatewise operations and val = lim_𝒰 val_i, is a continuous rank lattice. This holds for every ultrafilter.

Route:

- The operations pass to the quotient by the joint Lipschitz inequality (1.2(c)), and (i) passes to the limit.
- For (ii): if a ≤ b and a ≁ b, then val(b) − val(a) = lim_𝒰 rd(a_i ⊓ b_i, b_i) > 0.
- For (iii), replace the representatives a_n by the finite joins a₀ ⊔ ⋯ ⊔ a_n, which are equivalent and increase in each coordinate. Then split on 𝒰.
  - *𝒰 closed under countable intersections* (`CountableInterFilter`). On a member of 𝒰, every val_i(a_(n,i)) equals its 𝒰-limit, for all n at once. There b_i = ⨆_n a_(n,i) works, by 1.3(b).
  - *Otherwise.* Choose members t₁ ⊇ t₂ ⊇ ⋯ of 𝒰 with empty intersection, on which val_i(a_(k,i)) is within 1/n of its limit for k ≤ n. Put b_i = a_(n,i) for i ∈ t_n ∖ t_(n+1).
- Condition (iv) is dual.

*Needs:* 1.2, 1.3; Mathlib `Ultrafilter`, `Filter.Germ`, `CountableInterFilter`, `le_nhds_lim`.

**Checks.**

- *Constant families.* For L_i = [0, 1] and every ultrafilter, the ultraproduct contains [0, 1] through the constant families.
- *Limits do not commute without the diagonal choice.* For L_i = [0, 1] with a nonprincipal ultrafilter on ℕ, let a_(n,i) be ⊥ for n < i and ⊤ for n ≥ i. Each a_n has val 0 in the ultraproduct. The coordinatewise join ⊤ is an upper bound with val 1, not the bound required by (iii). The diagonal choice gives b = ⊥.

(AAC26, SS/FiniteMassSystems/AppUltrafilter.lean, MU/UltraproductsAndIdempotents/TransitionMap.lean.)

### 11.5 Ultraproducts of measured and finite-mass systems

Let (M_i) be measured systems over R and 𝒰 an ultrafilter on the index set. Suppose some countable family of members of 𝒰 has its intersection consisting only of indices i with M_i complete. This holds when 𝒰 is not closed under countable intersections, and when 𝒰-almost every M_i is complete.

- (a) Form the product system: its module is ∏_i W_i, its distinguished subspaces are the products ∏_i S_i with S_i ∈ Sub_(M_i)(ι), and its rel is lim_𝒰 rel_i in [0, ∞]. It is a complete measured system. By 11.3 it has a strict complete quotient N with rel_N the 𝒰-limit.
- (b) Suppose the M_i are finite-mass systems with mass bounded on a member of 𝒰. Then N is a finite-mass system, for every ultrafilter. The surjections ∏_i Sub_(M_i)(ι) → Sub_N(ι) commute with all operations, and rank_N is the 𝒰-limit of the ranks. Each lattice Sub_N(ι) is the ultraproduct of the lattices Sub_(M_i)(ι) of 11.4.

Route:

- (a) The axioms pass to 𝒰-limits, since addition is continuous on [0, ∞]. For completeness, let t be the intersection of the countable family, and split into three cases.
  - *t ∉ 𝒰.* Intersect each member of the family with the complement of t. The new members lie in 𝒰 and have empty intersection.
  - *t ∈ 𝒰, and 𝒰 not closed under countable intersections.* Take members of 𝒰 with empty intersection.
  - In these two cases, choose the bound by a diagonal choice of representatives along the decreasing finite intersections of the family, as in the second case of 11.4. This step is outlined here.
  - *t ∈ 𝒰, and 𝒰 closed under countable intersections.* On a member of 𝒰 inside t, every rel_i(A_(n,i), A_(0,i)) equals its 𝒰-limit, for all n at once. So the coordinatewise bounds given by completeness of the M_i work, as in the first case of 11.4.
- (b) For finite-mass systems, inclusions in the product are coordinatewise and rel is a difference of ranks. So the route of 11.4 applies verbatim and gives completeness for every ultrafilter. In N, rel = 0 in both directions identifies exactly the families with lim_𝒰 rd_i = 0, which is the relation of 11.4.

*Needs:* 10.1–10.3, 11.3, 11.4; Mathlib `Ultrafilter`, `Submodule.pi`.

**Checks.**

- *Fields.* For the field systems of fields K_i, each of mass 1, N has mass 1. If A_i ⊆ K_i² is a line for 𝒰-almost every i, the class of (A_i) has rank 1 in Sub_N(2), whose total rank is 2.
- *Unbounded masses.* If the masses are unbounded on every member of 𝒰, rel(W, 0) = ∞ and N is not of finite mass.

(AAC26, SS/MeasuredSystems/UltrafilterSubmoduleSystemProduct.lean, SS/MeasuredSystems/ProductSubmodules.lean, SS/MeasuredSystems/SymPartialSups.lean, SS/MeasuredSystems/OverValuationCondition.lean, SS/FiniteMassSystems/AppUltrafilter.lean.)

### 11.6 Completion

Every measured system M has a morphism φ into a strict complete measured system N with rel_N(φA, φB) = rel_M(A, B), and with dense image in every Sub_N(ι) for the distance rel(A, B) + rel(B, A). It has a universal property. Let ψ : M → P be a morphism into a strict complete system with rel_P(ψA, ψB) = c·rel_N(φA, φB) for a constant c ≥ 0. Then there is exactly one morphism χ : N → P with χ∘φ = ψ and rel_P(χA, χB) = c·rel_N(A, B).

Route:

- *Construction.* Take the ultrapower of M over a nonprincipal ultrafilter on ℕ, which is not closed under countable intersections. By 11.5(a) it has a strict complete quotient, and the diagonal map is rel-preserving. Let N be the closure of the image of the diagonal.
  - The operations do not increase the distance (10.1), so the closure is closed under them.
  - A closed subfamily of a complete system is complete.
- *Universal property.* Define χ on the dense image by χ(φA) = ψA. This is well defined by strictness of P, and c-Lipschitz. Extend it by continuity into P, whose lattices Sub_P(ι) are complete for δ (10.1).
  - The morphism laws pass to limits.
  - Uniqueness holds because two such χ agree on a dense set and limits in P are unique.
  - For c = 0, strictness forces P to be the zero system.

*Needs:* 10.1, 11.3, 11.5.

**Checks.**

- *Complete strict input.* For M complete and strict, φ is an isomorphism onto N.
- *Relative size 0.* For rel ≡ 0 on a nonzero system, rel_N(φA, φB) = 0 forces φ(W) = φ(0) by strictness, so N is the zero system.

(AAC26, SS/MeasuredSystems/WittVector.lean, SS/MeasuredSystems/Congr.lean.) The construction parallels the completion of a von Neumann regular ring in the metric of a rank function; no statement here uses the comparison.

### Examples

The kernel preorders of surjective morphisms; the separation of rel ≡ 0; ultraproducts of [0, 1] and of field systems; completions of dense families.

### Dependencies

11.1 uses 9.1–9.3. 11.2 uses 9.1–9.4 and 11.1. 11.3 uses 10.1 and 11.2. 11.4 uses 1.2–1.3. 11.5 uses 10.1–10.3, 11.3 and 11.4. 11.6 uses 10.1, 11.3 and 11.5.

## Layer 12: Constructions of finite-mass systems

### 12.1 Rank-preserving morphisms and actions

A morphism φ between finite-mass systems is rank-preserving if rank(φA) = rank(A) for all A. Such a φ:

- preserves rel and is injective;
- commutes with arbitrary joins and meets of the lattices Sub(ι);
- has target mass equal to its source mass.

An action of a group G on a finite-mass system by rank-preserving morphisms is an action (9.3) all of whose automorphisms preserve rank.

Route:

- rel(φA, φB) = rank(φA) − rank(φA ∩ φB) = rank(A) − rank(A ∩ B), since φ preserves meets.
- Injectivity is strictness.
- Arbitrary joins are rank-distance limits of directed finite joins (1.3(b)), and φ is isometric.

*Needs:* 9.3, 10.2, 10.3, 1.3.

**Checks.**

- *A non-example.* The morphism of a field system to the zero system is not rank-preserving.
- *General linear groups.* For a nonzero finite-dimensional space V over K, take the system of all subspaces of the V^ι with rank dim/dim V, of mass 1. Then GL(V) acts on it by rank-preserving automorphisms A ↦ g^ι(A).

(AAC26, SS/MeasuredSystems/FiniteMassSubmoduleSystemSub.lean for rank-preserving morphisms, SS/FiniteMassSystems/ComapSubmodule2.lean for actions by them.)

### 12.2 Finite products

For finitely many finite-mass systems M_i over R, consider the module ∏ W_i, whose distinguished subspaces are the products of distinguished subspaces, with rel the sum of the rel_i. It is a finite-mass system of mass Σ mass_i.

Route: the axioms and completeness hold coordinatewise.

*Needs:* 10.1–10.2.

**Checks.**

- The product of the field systems of K and K has mass 2. Its Sub(1) consists of the products A₁ × A₂ of subspaces, not all subspaces of K²: the diagonal is not distinguished.

(AAC26, SS/MeasuredSystems/ProductSubmodules.lean for the product submodule system of a family, SS/FiniteMassSystems/FiniteMassSubmoduleSystemLaxHom.lean for the finite-mass product with the summed relative size.)

### 12.3 Sub-quotients

Let M be a strict complete measured system, finite mass not assumed, and B ⊆ A in Sub(κ) with rel(A, B) < ∞. Write A^ι for the x ∈ W^(ι×κ) with (x(i, k))_k ∈ A for every i. The sub-quotient A/B is defined as follows.

- Its module is A/B.
- Its distinguished subspaces in ι coordinates are the subspaces of (A/B)^ι whose preimage in A^ι is distinguished. They correspond to the distinguished subspaces of M between B^ι and A^ι.
- Its relative size is that of M.

A/B is a finite-mass system of mass rel(A, B), with rank(S) = rel(S, B^ι). For a ι′ × ι matrix t acting on the first coordinates, the image of S corresponds to tS + B^(ι′), and the preimage of S′ to t⁻¹S′ ∩ A^ι. Its one-coordinate lattice is the interval [B, A] of Sub(κ) with val(S) = rel(S, B). When M has finite mass, this val is rank(S) − rank(B).

Route:

- t maps A^ι into A^(ι′), because each row of tx is a combination of rows of x.
- Axiom (iv): the preimage of tS′ + D′ is tS + D, and that of t⁻¹D′ is t⁻¹D ∩ A^ι. Then (iv) of M and (ii) give rel(tS + D, D) = rel(S, t⁻¹D) = rel(S, t⁻¹D ∩ A^ι).
- Strictness and completeness come from M, and the mass is rel(A, B).

*Needs:* 10.1–10.3, 9.2.

**Checks.**

- *Fields.* For the field system of K, κ = 1, A = K and B = 0, A/B is the field system again.
- *An infinite-mass ambient.* In K[x], with A = K[x]_(≤ 3) and B = K[x]_(≤ 1), the sub-quotient has mass 2. Here the ambient measured system has infinite mass.

(AAC26, SS/FiniteMassSystems/FiniteMassSubmoduleSystemLaxHom.lean, over the submodule system of SS/MeasuredSystems/ProductSubmodules.lean; SS/FiniteMassSystems/IccSub.lean for the interval case κ = 1.)

### 12.4 Lax morphisms and graded systems

- (a) A lax morphism M → N of finite-mass systems is a family of monotone maps φ_ι : Sub_M(ι) → Sub_N(ι) with the following properties: rank(φ_ι A) = rank(A); φ_ι(W^ι) = W^ι; t(φ_ι A) ⊆ φ_κ(tA) and φ_ι(t⁻¹B) ⊆ t⁻¹(φ_κ B) for every κ × ι matrix t; and φ_(ι⊕κ)(A ⊕ B) = φ_ι(A) ⊕ φ_κ(B).
- (b) Let M be a finite-mass system and C : W = c₀ ⊇ c₁ ⊇ ⋯ ⊇ c_n = 0 a finite chain in Sub(1), with J = {0, …, n − 1}. The graded system gr_C(M) is the sub-quotient (12.3) of ∏_(j∈J) c_j by ∏_(j∈J) c_(j+1) in Sub(J). Its module is ∏_j c_j/c_(j+1).
  - The map S ↦ ∏_j (S ∩ c_j^ι + c_(j+1)^ι) is a lax morphism M → gr_C(M).
  - The map (S_j)_j ↦ ∏_j S_j is a rank-preserving morphism from the product (12.2) of the sub-quotients c_j/c_(j+1) to gr_C(M). It sends the family of images of S in the c_j/c_(j+1) to the image of S under the lax morphism.

Route:

- *Rank of the lax map.* Modularity gives rank(S ∩ c_j^ι + c_(j+1)^ι) − rank(c_(j+1)^ι) = rank(S ∩ c_j^ι) − rank(S ∩ c_(j+1)^ι). The sum over j telescopes to rank(S).
- *Lax conditions.* Image: t(S ∩ c_j^ι + c_(j+1)^ι) + c_(j+1)^κ ⊆ tS ∩ c_j^κ + c_(j+1)^κ, because t maps c_(j+1)^ι into c_(j+1)^κ. Preimages are similar. Direct sums are computed coordinatewise.
- *The product morphism.* Products commute with ∩ and + in each j-coordinate, and with matrices acting on the ι-coordinates. Rank is additive on products (10.2). The image of S in c_j/c_(j+1) is S ∩ c_j^ι + c_(j+1)^ι.

*Needs:* 12.2, 12.3, 10.2.

**Checks.**

- *Two-step chain.* Take the system of all subspaces of the powers of V = K², with rank the dimension (mass 2), and C : V ⊇ ℓ ⊇ 0. Then gr_C has module V/ℓ × ℓ, of mass 2. The lax map sends S to ((S + ℓ)/ℓ) × (S ∩ ℓ). So it sends a line ℓ′ ≠ ℓ to V/ℓ × 0 and sends ℓ to 0 × ℓ, both of rank 1.
- *Lax, not a morphism.* For distinct lines ℓ′, ℓ″, both different from ℓ, the lax map sends ℓ′ ⊓ ℓ″ = 0 to 0, while the meet of the images of ℓ′ and ℓ″ is V/ℓ × 0. So it does not preserve meets.

(AAC26, SS/FiniteMassSystems/FiniteMassSubmoduleSystemLaxHom.lean, MU/QuotientAndGradedSystems/SubBot.lean.) gr_C(M) is the analogue of the associated graded module of a filtered module; no statement here uses the comparison.

### 12.5 Generated closures

Let 𝒰 be a set of one-coordinate distinguished subspaces of a finite-mass system M. The rank-distance closure of the family generated by 𝒰 (9.4), with the module and relative size of M, is a finite-mass system.

Route: intersection, sum, images and preimages do not increase rank distance (1.2(c), 10.2). So the closure of a family closed under them is again closed under them. By 1.3, increasing and decreasing sequences converge in rank distance to their joins and meets, which therefore lie in the closure.

*Needs:* 9.4, 10.2, 10.3, 1.2, 1.3.

**Checks.**

- For 𝒰 = ∅ in the field system, the generated family is already closed and is the least system: in one coordinate it is {0, K}.
- *One line.* In the system of all subspaces of the powers of K² with normalised dimension, the family generated by 𝒰 = {ℓ} is {0, ℓ, K²} in one coordinate. Rank distances are half-integers, so the family is closed, and ℓ has rank 1/2 in the resulting finite-mass system of mass 1.

(AAC26, SS/FiniteMassSystems/GenClosure.lean.)

### Examples

Products of field systems; sub-quotients of K[x] of finite mass; the graded system of a line in K²; generated closures.

### Dependencies

12.1 uses 9.3, 10.2–10.3 and 1.3. 12.2 uses 10.1–10.2. 12.3 uses 10.1–10.3 and 9.2. 12.4 uses 12.2–12.3. 12.5 uses 9.4, 10.2–10.3 and 1.2–1.3.

## Layer 13: The coordinate algebra and independence

### 13.1 The coordinate algebra

For a submodule system M over R, let E(M) be the set of R-linear endomorphisms f of W whose graph {(w, f(w))} lies in Sub(2). It is an R-subalgebra of End(W). If A, B ∈ Sub(1) satisfy A ∩ B = 0 and A + B = W, there is exactly one idempotent e ∈ E(M) with e(W) = A and (1 − e)(W) = B.

Every morphism φ : M → N of submodule systems over R (9.3) induces an R-algebra homomorphism E(M) → E(N), f ↦ f_φ, characterised by graph(f_φ) = φ(graph f). It is compatible with images: f_φ(φA) = φ(f(A)) for A ∈ Sub_M(1).

Route:

- *Subalgebra.* The graph of the identity is the image of W under the column (1, 1). The graph of r·f is the image of the graph of f under diag(1, r). The graph of f + g is the image under (w, u, v) ↦ (w, u + v) of the triples with (w, u) and (w, v) in the two graphs; this set of triples is an intersection of preimages. The graph of fg is obtained in the same way.
- *Idempotents.* The graph of the projection onto A along B is the image of A ⊕ B under (a, b) ↦ (a + b, a). An idempotent is determined by its image and its kernel.
- *Morphisms.* Let Γ = graph f. Its first projection is W, so the first projection of φ(Γ) is φ(W) = W_N. The subspace 0 × W is the preimage of 0 under the first projection, so φ(0 × W) = 0 × W_N, and φ(Γ) ∩ (0 × W_N) = φ(Γ ∩ (0 × W)) = φ(0) = 0. Hence φ(Γ) is the graph of an R-linear endomorphism of W_N, which lies in E(N) because φ(Γ) is distinguished. The identity, r·f, f + g and fg are obtained from W and the graphs of f and g by the same fixed images, preimages and intersections in every system, and φ commutes with all of them. f(A) is the second projection of Γ ∩ (A × W), which gives the compatibility with images.

*Needs:* 9.1–9.3; Mathlib `Subalgebra`, `Module.End`, `AlgHom`.

**Checks.**

- *Fields.* For the field system of K^n, presented with W = K^n and all subspaces distinguished, E(M) is all of End(K^n).
- *Least systems.* For W = ℤ/2 × ℤ/4 with the least system, the idempotent onto ℤ/2 × 0 along 0 × ℤ/4 is not in E(M), because ℤ/2 × 0 is not distinguished (9.4, Checks).
- *The zero morphism.* For a field K, the field system with W = K has E(M) = End(K) = K. Its morphism onto the zero system induces K → 0, an R-algebra homomorphism that is neither injective nor ρ-preserving (compare 13.2(d)).

(AAC26, SS/MeasuredSystems/KillScalar.lean, the algebra homomorphism of a morphism at the end of that file.)

### 13.2 The rank metric on the coordinate algebra

In a finite-mass system M, put ρ(f) = rank(f(W)) for f ∈ E(M).

- (a) ρ(f + g) ≤ ρ(f) + ρ(g), ρ(fg) ≤ min(ρ(f), ρ(g)), and ρ(f) = 0 exactly when f = 0.
- (b) *Graph criterion.* A distinguished Γ ⊆ W² whose first projection is W and with rank(Γ) = mass is the graph of an element of E(M).
- (c) rd(graph f, graph g) = 2ρ(f − g). E(M) is complete for the metric ρ(f − g).
- (d) For a rank-preserving morphism φ : M → N of finite-mass systems, the R-algebra homomorphism f ↦ f_φ of 13.1 preserves ρ and is injective.

Route:

- (a) (f + g)(W) ⊆ f(W) + g(W) and fg(W) ⊆ f(W). For distinguished A, f(A) is the second projection of graph(f) ∩ (A × W). That intersection has rank rank(A), by rank–nullity for the first projection, so rank(f(A)) ≤ rank(A) by rank–nullity for the second. With A = g(W) this gives ρ(fg) ≤ ρ(g). The last claim is strictness.
- (b) By rank–nullity, Γ ∩ (0 × W) has rank mass − mass = 0, so it is 0 by strictness. Hence Γ is the graph of a function, which is linear because Γ is a submodule.
- (c) graph f ∩ graph g projects isomorphically onto ker(f − g), which has rank mass − ρ(f − g). The graphs have rank mass. The graphs form a closed subset of the complete lattice Sub(2) (10.3, 1.3(c)), because the first projection and rank are continuous. Then (b) identifies the limits.
- (d) By the compatibility with images in 13.1, f_φ(W_N) = φ(f(W)), so ρ(f_φ) = rank(φ(f(W))) = ρ(f). As f ↦ f_φ is additive, ρ(f_φ − g_φ) = ρ(f − g), which vanishes only for f = g by (a).

*Needs:* 13.1, 10.2, 10.3, 12.1, 1.3.

**Checks.**

- *Matrices.* For n ≥ 1 and the field system of K^n with normalised dimension, ρ(f) = rank(f)/n. The metric ρ(f − g) is the normalised rank metric on matrices, which is complete because it is discrete.
- *Rank-1 idempotents.* With n = 2, ρ(e₁₁) = ρ(e₂₂) = 1/2, ρ(e₁₁ + e₂₂) = 1 and ρ(e₁₁·e₂₂) = 0.

(AAC26, SS/FiniteMassSystems/FinrankLeMinpoly.lean, SS/FiniteMassSystems/ExistsLimSig.lean.) E(M) with ρ parallels a rank function on a von Neumann regular ring, and the graph criterion parallels the coordinatisation of complemented modular lattices; no statement here uses the comparison.

### 13.3 Independent families

Let M be a finite-mass system over a commutative ring R, and 𝒰, 𝒰′ sets of one-coordinate distinguished subspaces. They are independent if rank(S ⊠ T) = rank(S)·rank(T) for all finite ι, κ, every S ∈ Sub(ι) in the family generated by 𝒰, and every T ∈ Sub(κ) in the family generated by 𝒰′.

- (a) If some two families are independent, then W = 0 or the mass is 1.
- (b) In one coordinate, S ⊠ T = S ∩ T. So independence gives rank(S ∩ T) = rank(S)·rank(T), as for independent events.

Route:

- (a) W lies in every generated family, as the preimage of 0 under the zero matrix, and W ⊠ W = W in one coordinate. So mass = mass², which forces mass 0 or 1, and mass 0 forces W = 0 by strictness.
- (b) An array with one row and one column has its column in S and its row in T.

*Needs:* 9.2, 9.4, 10.2.

**Checks.**

- *Tensor products.* For nonzero finite-dimensional spaces V, V′ over a field, W = V ⊗ V′ with all subspaces distinguished and rank = dim/(dim V·dim V′) is a finite-mass system of mass 1. The families {A ⊗ V′} and {V ⊗ B} are independent.
  - Their generated subspaces in W^ι = V^ι ⊗ V′ and in W^κ = V ⊗ V′^κ are of the form A′ ⊗ V′ and V ⊗ B′.
  - S ⊠ T = A′ ⊗ B′ in V^ι ⊗ V′^κ, of rank (dim A′/dim V)·(dim B′/dim V′).
- *Mass 2.* In the product of two copies of a mass-1 system (12.2), no two families are independent.

(AAC26, P/Framework/BinaryFormFiltrations/LocalConditionsAtPoints/Indep.lean, P/Framework/GaussianModelRealization/GaussianModels/BinaryGaussianModel.lean.) The source states independence for a finite-mass system over a field and without the mass hypothesis; the statement over a commutative ring is this roadmap's. (a) shows that it is satisfiable only at mass 0 or 1.

### Examples

Matrix algebras with the normalised rank metric; idempotents of complementary subspaces; tensor products V ⊗ V′ with their independent families.

### Dependencies

13.1 uses 9.1–9.3. 13.2 uses 13.1, 10.2–10.3, 12.1 and 1.3. 13.3 uses 9.2, 9.4 and 10.2.

## Downstream consumers

ContinuousRankLatticesAndFiltrationsPartII continues the filtration strand. It is planned to use these sections:

- 1.3(b), (c) and 1.4(b): directed joins as rank-distance limits, completeness of rd, and the measure algebra;
- 3.1–3.4: square-integrable filtrations, the finite-step ones, reparametrisations and images;
- 4.2–4.4: joint rank measures, marginals, slice measures and moments, and ν_(φ∘x, ψ∘y) as an image measure;
- 5.1, 5.3, 6.2, 6.4: the distance with d² = ∫ (s − t)² dν_(x,y), the metric, completeness and density;
- 7.1, 7.2: the sup-convolution and the moment identities M(x ∗ y, x ∗ y) = M(x, x) + M(y, y) + 2M(x, y) and M(x, x ∗ y) = M(x, x) + M(x, y) of 7.2(c);
- 8.1, 8.3: supermodularity of S ↦ M(z, 1_S), the layer-cake identities, and the mixed-moment inequality;
- 10.3, 12.1 and 11.4: the lattices Sub(ι), rank-preserving morphisms and actions, and ultraproducts of continuous rank lattices.

LatticeSystemsWithRealScalingAndPlaces is planned to state lattice systems with a real shift and places as submodule systems and L² filtrations over them. RealisationOfMatrixRankFunctionals is planned to realise matrix rank functionals by submodule systems, using 1.2, 9.1–9.4, 10.1–10.3, 11.3, the outlined 11.5(a), 11.6 and the sub-quotient of 12.3.

Existing roadmaps could cite results here:

- VonNeumannAlgebras Layer 5, for 1.4(c) as an example of its finite factors;
- CopulasAndDependenceBounds, for 4.1 as the bivariate survival functions behind its copulas;
- MatroidOptimization 4.2–4.3 and CooperativeGames 2.3, for the comparison in 8.2.

## Scope and ownership

This roadmap owns:

- real-valued and continuous rank lattices, the rank distance, directed joins and the distributive laws, intervals, and the classical examples of 1.4 as continuous rank lattices;
- the staircase identity and the two-chain meet formula in modular lattices;
- square-integrable filtrations of a continuous rank lattice: their operations, reparametrisations, images, joint rank measures and slice measures, distance and moments, completeness and density, sup-convolution, and integrated degrees with their supermodularity and superadditivity;
- bivariate survival functions on ℝ² and their measures (4.1);
- submodule systems, morphisms, congruence preorders, generated families and the least system;
- measured and finite-mass systems with their rank laws;
- realisation of families of submodules, congruence quotients, separation, ultraproducts of continuous rank lattices and of measured systems, and completion;
- rank-preserving and lax morphisms, finite products, sub-quotients, graded systems and generated closures;
- the coordinate algebra, its rank metric, and independent families.

Outside this roadmap, and belonging to ContinuousRankLatticesAndFiltrationsPartII, which continues it: Hadamard spaces and cones over them, the CAT(0) cone of L² filtrations, functional calculus, opposite filtrations, the canonical filtration of a supermodular degree, and ultralimits of filtrations. Outside this roadmap, and planned for later roadmaps of the source family (LatticeSystemsWithRealScalingAndPlaces for the first item, RealisationOfMatrixRankFunctionals for the second, and roadmaps planned under the names ArithmeticGaussianGeometriesPartII for the third and EntropyProfilesAndGaussianModels with its Part II for the fourth):

- shift lattices, lattice systems with a real shift, closed systems over ℤ and places;
- the realisation of labelled matrix rank functionals by submodule systems;
- base change of finite-mass systems along algebraic field extensions;
- partition paths and Gaussian models.

Roadmaps and libraries that use nearby words own other objects.

- VonNeumannAlgebras V5.LatticeFinite owns the general theorem that the projections of a von Neumann algebra form a modular lattice exactly when it is finite. 1.4(c) uses only the faithful normal tracial case, and derives modularity from 1.1. VonNeumannAlgebras Layer 2 owns the measure algebra of a finite measure as a carrier of L² separability. 1.4(b) uses the Tau Ceti carrier directly.
- Tau Ceti `TauCeti.RankDegree` treats lattices with an ℕ-valued strictly monotone modular rank and their Harder–Narasimhan filtrations. Its rank makes the lattice a real-valued lattice (1.1, Checks). Its filtrations bear on ContinuousRankLatticesAndFiltrationsPartII.
- CopulasAndDependenceBounds treats copulas and the Hoeffding covariance identity; 4.1 treats general survival functions.
- MatroidOptimization and CooperativeGames own the greedy argument for set functions on all subsets of a finite set.
- PadicFamilies uses "open-submodule system" for a different notion.

Stated elsewhere and used here, not restated:

- Mathlib: modular lattices, metric completeness, module length and dimension, Stieltjes measures, Radon–Nikodym derivatives, product and image measures, π-system uniqueness, Tonelli, Fubini and the layer-cake formula, convergence in measure, Fatou's lemma, dominated convergence, ultrafilters and filters closed under countable intersections.
- Tau Ceti: the measure algebra of sets of finite measure with its lattice operations and metric, and the submodularity predicate.
- VonNeumannAlgebras: the complete projection lattice with Vigier's theorem and Kaplansky's parallelogram law (Layer 2), normal functionals (V4.Core) and the tracial predicate (V4.Normality), and the faithful normal trace of a II₁ factor with its values (Layer 5).

## Exact supplier contracts

### From Mathlib

- `Order/ModularLattice.lean`: `IsModularLattice`, `sup_inf_assoc_of_le`, used in 1.1 and Layer 2.
- `Order/CompleteLattice/Defs.lean`: `CompleteLattice`; `Order/GaloisConnection/Defs.lean`: `GaloisConnection`; used in 1.3 and 10.3.
- `Topology/MetricSpace/Cauchy.lean`: `Metric.complete_of_cauchySeq_tendsto`, `Metric.complete_of_convergent_controlled_sequences`, used in 1.3 and 6.2.
- `Topology/EMetricSpace/Defs.lean`: `EMetricSpace`; `Topology/UniformSpace/Cauchy.lean`: `CompleteSpace`; used in 1.3 and 10.1.
- `RingTheory/Length.lean`: `Module.length`, `Module.length_eq_add_of_exact`, `Submodule.height_strictMono`; `LinearAlgebra/FiniteDimensional/Lemmas.lean`: `Submodule.finrank_sup_add_finrank_inf_eq`, `Submodule.finrank_lt_finrank_of_lt`; used in 1.4(a) and 10.3.
- `MeasureTheory/Measure/Basic.lean`: `MeasureTheory.measure_union_add_inter`, used in 1.4(b).
- `MeasureTheory/Measure/Stieltjes.lean`: `StieltjesFunction`, `StieltjesFunction.measure`; `MeasureTheory/Constructions/BorelSpace/Order.lean`: `MeasureTheory.Measure.ext_of_Ici`; used in 4.1.
- `MeasureTheory/Measure/Decomposition/Lebesgue.lean`: `MeasureTheory.Measure.rnDeriv`; `MeasureTheory/Measure/Decomposition/RadonNikodym.lean`: `MeasureTheory.Measure.withDensity_rnDeriv_eq`, `MeasureTheory.Measure.rnDeriv_le_one_of_le`; used in 4.1.
- `MeasureTheory/Measure/Typeclasses/Finite.lean`: `MeasureTheory.ext_of_generate_finite`, used in 4.1, 4.2, 4.4 and 7.1.
- `MeasureTheory/Measure/Prod.lean`: `MeasureTheory.Measure.prod`, `MeasureTheory.lintegral_prod`; `MeasureTheory/Integral/Prod.lean`: `MeasureTheory.integral_prod`; used in 4.1, 5.1 and 8.1.
- `MeasureTheory/Integral/Layercake.lean`: `MeasureTheory.lintegral_comp_eq_lintegral_meas_le_mul`, used in 5.1 and 8.1.
- `MeasureTheory/Integral/Bochner/Basic.lean`: `MeasureTheory.integral_mul_le_Lp_mul_Lq_of_nonneg`, used in 5.2 and 8.1.
- `MeasureTheory/Function/ConvergenceInMeasure.lean`: `MeasureTheory.tendstoInMeasure_of_tendsto_eLpNorm_of_ne_top`, `MeasureTheory.TendstoInMeasure.exists_seq_tendsto_ae`, used in 6.1.
- `MeasureTheory/Integral/Lebesgue/Add.lean`: `MeasureTheory.lintegral_liminf_le`, used in 6.2; `MeasureTheory/Integral/DominatedConvergence.lean`: `MeasureTheory.tendsto_integral_of_dominated_convergence`, used in 6.4.
- `Algebra/Module/Pi.lean`: `LinearMap.pi`, `LinearMap.proj`; `LinearAlgebra/Pi.lean`: `Submodule.pi`; `Algebra/Module/Submodule/Map.lean`: `Submodule.map`, `Submodule.comap`; `LinearAlgebra/Quotient/Defs.lean`: `Submodule.mkQ`; used in Layers 9–13.
- `Order/Hom/BoundedLattice.lean`: `BoundedLatticeHom`, used in 9.3; `Algebra/Algebra/Subalgebra/Basic.lean`: `Subalgebra`; `Algebra/Module/LinearMap/End.lean`: `Module.End`; `Algebra/Algebra/Hom.lean`: `AlgHom`; used in 13.1.
- `Order/Filter/Ultrafilter/Defs.lean`: `Ultrafilter`; `Order/Filter/Germ/Basic.lean`: `Filter.Germ`; `Order/Filter/CountableInter.lean`: `CountableInterFilter`; `Topology/Basic.lean`: `le_nhds_lim`; used in 11.4–11.6.
- `Order/Bounds/Defs.lean`: `IsLUB`, `IsGLB`; `Order/Directed.lean`: `DirectedOn`; used in 1.3(d).
- `Order/Sublattice.lean`: `Sublattice`, used in 8.2 and 10.3; `Order/BoundedOrder/Basic.lean`: `Subtype.boundedOrder`, used in 10.3.
- `Topology/MetricSpace/Defs.lean`: `MetricSpace`, used in 1.2, 5.3 and 6.2; `Topology/Defs/Filter.lean`: `ContinuousWithinAt`, used in 4.1; `Analysis/Real/Sqrt.lean`: `Real.sqrt`, used in 5.1.
- `MeasureTheory/Measure/Typeclasses/Finite.lean`: `MeasureTheory.IsFiniteMeasure`, used in 4.1–4.2; `MeasureTheory/Measure/Map.lean`: `MeasureTheory.Measure.map`, used in 4.4 and 7.1.
- `Data/Matrix/Mul.lean`: `Matrix.mulVec`, which `matrixAct` agrees with for W = R, used in 9.1; `LinearAlgebra/Matrix/Module.lean`: `Matrix.Module.matrixModule`, `Matrix.Module.smul_apply`, the action of square matrices on ι → W, which `matrixAct` agrees with for κ = ι, used in 9.1; `Algebra/Module/Submodule/Map.lean`: `Submodule.comap_zero`, used in 10.3.
- `ENNReal`, `MeasureTheory.IntegrableOn`, `Finsupp`, `Matrix`.

### From Tau Ceti

- `TauCeti/MeasureTheory/Measure/FiniteMeasuredSets.lean`: `TauCeti.FiniteMeasuredSets` (sets of finite measure as a pseudometric generalized Boolean algebra), its separation quotient with `TauCeti.FiniteMeasuredSets.instGeneralizedBooleanAlgebraSeparationQuotient`, `TauCeti.FiniteMeasuredSets.mk_le_mk_iff`, `TauCeti.FiniteMeasuredSets.mk_eq_mk_iff_ae_eq`, `TauCeti.FiniteMeasuredSets.dist_mk_mk`, used in 1.2, 1.4(b) and the Checks of Layers 3–7.
- `TauCeti/Order/Lattice/Submodular.lean`: `TauCeti.IsSubmodular`, used in the Conventions and 8.2.
- `TauCeti/Order/HarderNarasimhan/Basic.lean`: `TauCeti.RankDegree` (a strictly monotone modular ℕ-valued rank with a supermodular degree), used in the Checks of 1.1.

### From TauCetiRoadmap.VonNeumannAlgebras

- Layer 2: the complete projection lattice of a von Neumann algebra, Vigier's monotone convergence theorem with identification of the supremum and the strong limit, and Kaplansky's parallelogram law p ∨ q − p ~ q − p ∧ q, used in 1.4(c).
- V4.Core: normality of a bounded positive functional as preservation of bounded increasing positive nets (IsNormalFunctional there), used in 1.4(c).
- V4.Normality: the tracial predicate, used in 1.4(c).
- Layer 5: the faithful normal tracial state of a II₁ factor (exists_faithful_tracialState there) and the theorem that every value in [0, 1] is the trace of a projection, used in 1.4(c).

## References

- [AAC26] L. Alpöge, Anonymous and Claude, readable edition by A. V. Sutherland, *Lean proofs*, project 11-abc-roth-subspace-class-groups, GitHub repository AndrewVSutherland/alpoge-anon-claude, commit 91ea0fd, 2026; machine-written and unrefereed. Folders P/Framework/SubmoduleSystems and P/MetricUltralimits, with the two further files named in 9.2 and 13.3. Locators only.
- [Li21] H. Li, *Bivariant and extended Sylvester rank functions*, J. Lond. Math. Soc. (2) 103 (2021), 222–249; arXiv 1901.07158v2, whose numbering is used. Definition 3.1 and Theorem 3.3; comparison for 10.1.
- [Loc10] A. Lochmann, *Irreducible elements in metric lattices*, arXiv 1005.5155v1, 2010. Definition 3 and Lemma 4; comparison for 1.1–1.2.
