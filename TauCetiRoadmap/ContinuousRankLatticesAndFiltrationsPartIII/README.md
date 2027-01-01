# Roadmap: continuous rank lattices and their filtrations, part III

**Summary.** ContinuousRankLatticesAndFiltrations works with continuous rank lattices. Such a lattice L has a least element ⊥ and a greatest element ⊤, and carries a function val : L → ℝ with val(⊥) = 0 that is modular, val(a ⊔ b) + val(a ⊓ b) = val(a) + val(b), strictly increasing, and has limits along bounded monotone sequences. This roadmap drops the limit conditions and, wherever it can, also ⊥, ⊤ and val(⊥) = 0. A modular increasing val is an *isotone valuation*, and a modular strictly increasing one is a *positive valuation*. The rank distance rd(a, b) = val(a ⊔ b) − val(a ⊓ b) is then a pseudometric, respectively a metric. On these lattices the roadmap develops the lattice theory that the rest of the subject draws on: the sorting inequality, completeness, closed sets, maps that preserve val or pass to separation quotients, and lattice elements attached to subsets of the line.

Its headline statements:

- *Metric lattices.* Let val be a modular function on a lattice L. If val is increasing, rd is a pseudometric satisfying the sorting inequality rd(a ⊓ a′, b ⊓ b′) + rd(a ⊔ a′, b ⊔ b′) ≤ rd(a, b) + rd(a′, b′), and val descends to a strictly increasing modular function on the separation quotient of rd. Moreover rd is a metric exactly when val is strictly increasing, and then L is a modular lattice. More generally, the modular law (x ⊔ y) ⊓ z = x ⊔ (y ⊓ z) holds at x ≤ z whenever a modular function, with values in ℝ or in any preordered set with a right-cancellative addition, is strictly increasing on the interval [x, z].
- *Completeness.* A modular strictly increasing val has the limits along bounded monotone sequences exactly when rd is complete. Then every increasing net with val bounded above converges to its least upper bound, and dually.
- *Closed sublattices and extension.* Let L and L′ be continuous rank lattices. Every nonempty closed sublattice of L, ranked by val minus its value at its least element, is again one. Let S be a dense sublattice of L, and g : S → L′ monotone with val′(g(a)) = val(a) for a ∈ S, and suppose val′(⊤) ≤ val(⊤). Then exactly one monotone f : L → L′ with val′∘f = val and f(⊤) = ⊤ agrees with g on S.
- *Outer parts.* Let e assign to each pair of reals (u, v) an element e(u, v) of a continuous rank lattice. The outer part P_e(U) of a set U ⊆ ℝ is the meet of the elements lying above e(x − δ, x + δ) for every x ∈ U and all small enough δ > 0. Always P_e(U ∪ V) = P_e(U) ⊔ P_e(V). Suppose moreover that e(u, v) increases as the interval [u, v] grows, and that val(e(u, v)) ≤ c·ℓ_k whenever 0 < v − u < ℓ_k, for some c ≥ 0 and lengths ℓ_k > 0 tending to 0. Then val(P_e(U)) ≤ c·λ(U) in [0, ∞] for every U ⊆ ℝ, where λ is Lebesgue outer measure.

Three neighbours place the roadmap.

- ContinuousRankLatticesAndFiltrations supplies real-valued and continuous rank lattices, their completeness and their complete-lattice structure. Its first layer states, for those lattices, the special cases of the rules here.
- Mathlib supplies modular and topological lattices, the monotone convergence classes, the extension of uniformly continuous maps, and Besicovitch's covering theorem.
- Tau Ceti supplies lattice operations on separation quotients and the measure algebra of sets of finite measure, which is the guiding example.

Below, Layer 1 treats the sorting inequality in a lattice with a pseudometric, and shows that a lattice with a metric satisfying it is complete as soon as its monotone Cauchy sequences converge, that the limit of a sequence with summable steps is then the meet of the joins of its tails and the join of the meets of its tails, and that an increasing net with an upper bound then converges to the least upper bound of its terms, and dually. Layer 2 treats isotone valuations: relative ranks, the rank pseudometric and subadditivity. Layer 3 treats positive valuations: the characterisation of metric lattices, modularity and the metric lattice of an isotone valuation. Layer 4 relates metric lattices with complete metric to real-valued lattices, and treats monotone nets and joins of families. Layer 5 treats closed sets in preordered spaces with the convergence classes, closed sublattices and closures in topological lattices, Layer 6 val-preserving maps and their extension from dense sublattices, and Layer 7 outer parts over subsets of the line.

## Conventions

- **Lattices.** ⊔ and ⊓ are join and meet, and ⊥ and ⊤ the least and greatest elements when they exist. "Increasing" and "decreasing" are weak; strict monotonicity is said explicitly. A set is directed if every two of its members have an upper bound in it, and codirected dually. A net is a family indexed by a nonempty directed preorder, and it converges along the filter of tails (Mathlib's `Filter.atTop`). The empty finite join is ⊥, the empty finite meet ⊤, the empty sum 0.
- **Valuations.** For val : L → ℝ on a lattice L, the conditions are:
  - (V1), the modular law: val(a ⊔ b) + val(a ⊓ b) = val(a) + val(b);
  - (V2), monotonicity.

  An isotone valuation satisfies (V1) and (V2). A positive valuation satisfies (V1) and is strictly increasing. This is the terminology of Loc10, Definition 3, where a function with (V1) alone is a valuation. A valuation here is never a valuation of a field.
- **Rank quantities.** For any val, rel(a, b) = val(a) − val(a ⊓ b) is the relative rank and rd(a, b) = val(a ⊔ b) − val(a ⊓ b) the rank distance, the formulas of ContinuousRankLatticesAndFiltrations.
- **Metric lattices.** A metric lattice is a lattice with a positive valuation val and a metric whose distance is rd. Loc10, after Lemma 4, calls this a valuation metric lattice. A metric lattice "whose metric is complete" is complete for rd. By 4.1, those with ⊥ and ⊤ and val(⊥) = 0 are exactly the continuous rank lattices. "Complete lattice" keeps its order-theoretic meaning.
- **Sorting inequality.** For real p > 0, a lattice with a pseudometric d satisfies the sorting inequality of exponent p if d(x ⊓ y, x′ ⊓ y′)^p + d(x ⊔ y, x′ ⊔ y′)^p ≤ d(x, x′)^p + d(y, y′)^p for all x, x′, y, y′. Such a lattice is a sorting lattice of exponent p.
- **Real-valued and continuous rank lattices** are those of ContinuousRankLatticesAndFiltrations §1.1, with its conditions (i)–(iv): (i) is (V1), (ii) is strict increase, and (iii), (iv) are the limits along bounded monotone sequences. The complete-lattice structure of a continuous rank lattice is the one of ContinuousRankLatticesAndFiltrations §1.3(d), whose order, ⊔, ⊓, ⊥ and ⊤ are the given ones.
- **Measure.** λ is Lebesgue measure on ℝ, evaluated on every set U ⊆ ℝ as the infimum of λ(A) over measurable A ⊇ U. This is Mathlib's `MeasureTheory.volume` on arbitrary sets (`MeasureTheory.measure_eq_iInf`), an outer measure. Products in [0, ∞] follow 0·∞ = 0. The measure algebra of Lebesgue measure on [0, 1] is the continuous rank lattice of ContinuousRankLatticesAndFiltrations §1.4(b) for that measure; [A] is the class of a measurable A.
- **Formal statements.** The headline theorems are stated against the pinned Mathlib and Tau Ceti in the companion Lean file, in the namespace of this roadmap, and each declaration is named at its section below. The file follows ContinuousRankLatticesAndFiltrations.
  - Isotone and positive valuations are predicates on a function val on a lattice, `IsIsotoneValuation` and `IsPositiveValuation`.
  - A metric lattice is a positive valuation together with a metric space structure on L and the hypothesis that its distance is rd. A pseudometric space structure is used in the same way for an isotone valuation. That these structures exist is stated on its own, in 2.2 and 3.1.
  - The equivalence of 4.1 is between the real-valued-lattice predicate of ContinuousRankLatticesAndFiltrations §1.1 and completeness of that metric.
  - Layers 5 and 7 take a continuous rank lattice with its complete-lattice structure, as the filtration strand of ContinuousRankLatticesAndFiltrations does, apart from 5.1(a), which takes a join- or meet-semilattice with a topology having the convergence class. Layer 6 takes continuous rank lattices with their bounded-lattice structure only.
  - The definitions of ContinuousRankLatticesAndFiltrations that the statements use are restated with identical bodies: `IsRealValuedLattice`, `IsContinuousRankLattice` and `rankDist`.
  - The stated sections are 1.2, 2.2(b) and (e), 3.1, 3.2, 3.3(a)–(c), 4.1, 4.2(a), 5.1(a), 5.3(a) and (b), 6.2, 7.1(d) and 7.2, with the definitions of 1.1, 6.1 and 7.1 that they need. The other parts are the rules and API these theorems rest on, or general lemmas on closed sets and closures (5.1 apart from (a), 5.2, 5.4), and the README alone states them, with their Checks.
- **Sources.** LSABC26 locates the statements, by file under its folder src/Lib/ValuedLattice at commit 6b1a33c and by declaration. Its names "valued lattice", "dimension" and "part" are not used: the first is too close to the "real-valued lattice" of ContinuousRankLatticesAndFiltrations, which assumes more, and the others collide with the module rank and with Lean's `Part`. No declaration name of the companion Lean file is one of its declaration names. Loc10 is a classical comparison for Layers 2 and 3. The statements here are self-contained.

## Layer 1: Sorting lattices

### 1.1 The sorting inequality

Let X be a lattice with a pseudometric d, with no relation assumed between the order and d. Let p > 0 be real, and suppose X satisfies the sorting inequality of exponent p. On ℝ with d(s, t) = abs(s − t), the inequality says that the ℓ^p distance between two pairs of reals is not increased when each pair is replaced by its minimum and its maximum. There it holds for p ≥ 1, as t ↦ abs(t)^p is convex, and fails for every p < 1 (Checks). Lean: `SatisfiesSortingInequality`.

- (a) d(x ⊓ y, x′ ⊓ y′) ≤ d(x, x′) + d(y, y′), and d(x ⊔ y, x′ ⊔ y′) ≤ d(x, x′) + d(y, y′).
- (b) ⊓ and ⊔ are uniformly continuous on X × X, so X is a Mathlib `TopologicalLattice`.
- (c) If d is a metric, the set of pairs (a, b) with a ≤ b is closed in X × X, so X has Mathlib's `OrderClosedTopology`.

Route:

- (a) Put x′ = x. As p > 0, the term d(x, x)^p is 0 (`Real.zero_rpow`). Dropping the second term on the left leaves d(x ⊓ y, x ⊓ y′)^p ≤ d(y, y′)^p, so d(x ⊓ y, x ⊓ y′) ≤ d(y, y′), as t ↦ t^p is increasing on [0, ∞) (`Real.rpow_le_rpow_iff`). In the same way d(x ⊓ y, x′ ⊓ y) ≤ d(x, x′). The triangle inequality through x′ ⊓ y (`dist_triangle`) gives the bound for ⊓, and the same steps give it for ⊔.
- (b) By (a), x ↦ x ⊓ y and y ↦ x ⊓ y are 1-Lipschitz. So (x, y) ↦ x ⊓ y is 2-Lipschitz for the maximum distance on X × X (`LipschitzWith.uncurry`), and the same holds for ⊔.
- (c) a ≤ b exactly when a ⊓ b = a. Both sides are continuous in (a, b) by (b), and the set where two continuous maps into a metric space agree is closed (`isClosed_eq`).

*Needs:* Mathlib `TopologicalLattice`, `OrderClosedTopology`, `Real.zero_rpow`, `Real.rpow_le_rpow_iff`, `dist_triangle`, `LipschitzWith.uncurry`, `isClosed_eq`.

**Checks.** The first and the last Check also use 2.2(e), and the last the pentagon of 2.1. These sections come later; the statement and route of 1.1 do not use them.

- *Exponent 1 can be neither raised nor lowered.* In the subsets of {1, 2}, let d(A, B) be the number of elements of the symmetric difference A △ B.
  - At x = y = ∅, x′ = {1} and y′ = {2}, the left side is 0^p + 2^p and the right side is 1 + 1. So the inequality fails for every p > 1.
  - At x = ∅, x′ = {1, 2} and y = y′ = {1}, the left side is 1 + 1 and the right side is 2^p + 0^p. So it fails for every p < 1. These four sets lie in the chain ∅ ⊂ {1} ⊂ {1, 2}, a copy of 0 < 1 < 2 in ℝ, so the same quadruple refutes p < 1 on ℝ.
  - Both are equalities at p = 1, and the inequality holds at every quadruple for p = 1, by 2.2(e). So exponent 1 implies no other exponent.
- *Exponent 0 says nothing.* For p = 0 both sides equal 2 in every lattice with a pseudometric. Take the four-element Boolean lattice {⊥, a, b, ⊤} with all distances 1 except d(b, ⊤) = ε, where 0 < ε < 1. There (a) fails: d(a ⊓ b, a ⊓ ⊤) = d(⊥, a) = 1 > 0 + ε. So the exponent 0 must be excluded; every p > 0 gives (a), by its route.
- *A metric is needed in (c).* Take the pentagon with the isotone valuation of 2.1, Checks. Its rank distance satisfies the inequality with p = 1 (2.2(e)), and rd(a, c) = 0. The pair (c, a) is at distance 0 from (a, a), which lies in the order relation, but c ≰ a. So the relation is not closed.

(LSABC26, Lib/ValuedLattice/Basic.lean: the class IsSortingLattice, the theorems IsSortingLattice.dist_inf_le and IsSortingLattice.dist_sup_le, and the two instances after them, for nonzero natural exponents.)

### 1.2 Completeness from monotone Cauchy sequences

Let X be a lattice with a metric d satisfying the sorting inequality of some exponent p > 0. If every increasing Cauchy sequence and every decreasing Cauchy sequence in X converges, then X is complete. Lean: `SatisfiesSortingInequality.completeSpace`.

Route. By `Metric.complete_of_convergent_controlled_sequences`, it suffices that every sequence (u_n) with d(u_n, u_m) < 2^(−N−1) for all n, m ≥ N converges.

- The joins j(n, k) = u_n ⊔ ⋯ ⊔ u_(n+k) increase in k. As u_(n+k) ≤ j(n, k), 1.1(a) gives d(j(n, k), j(n, k+1)) ≤ d(u_(n+k), u_(n+k+1)) < 2^(−n−k−1).
- So k ↦ j(n, k) is an increasing Cauchy sequence (`cauchySeq_of_le_geometric_two`). Let J_n be its limit; then d(u_n, J_n) ≤ 2^(−n) (`dist_le_of_le_geometric_two_of_tendsto₀`).
- By 1.1(c), J_n is the least upper bound of the u_m with m ≥ n (`isLUB_of_tendsto_atTop`). So (J_n) decreases. Since d(J_n, J_(n+1)) ≤ 2^(1−n), it is Cauchy; let z be its limit.
- Finally d(u_n, z) ≤ 2^(−n) + d(J_n, z), which tends to 0.

*Needs:* 1.1; Mathlib `Metric.complete_of_convergent_controlled_sequences`, `cauchySeq_of_le_geometric_two`, `dist_le_of_le_geometric_two_of_tendsto₀`, `isLUB_of_tendsto_atTop`.

**Checks.**

- *The sorting inequality is needed.* Let M consist of ⊥, ⊤ and atoms a₁, a₂, …, with a_n ⊔ a_m = ⊤ and a_n ⊓ a_m = ⊥ for n ≠ m. Put d(a_n, a_m) = abs(1/n − 1/m), and let all other distances between distinct points be 1; this is a metric.
  - Chains in M have at most three elements, so monotone sequences are eventually constant and converge.
  - But (a_n) is Cauchy and has no limit.
  - The sorting inequality fails at x = x′ = y = a_n and y′ = a_m: the left side is d(a_n, ⊥)^p + d(a_n, ⊤)^p = 2, the right side abs(1/n − 1/m)^p.

(LSABC26, Lib/ValuedLattice/Basic.lean, completeSpace_of_monotone_or_antitone, for nonzero natural exponents.)

### 1.3 Limits of sequences with summable steps and of monotone nets

Let X be a lattice with a metric d satisfying the sorting inequality of some exponent p > 0, in which every increasing and every decreasing Cauchy sequence converges; by 1.2, these are the X whose metric is complete.

- (a) Let (x_n)_(n≥0) be a sequence in X with Σ_n d(x_n, x_(n+1)) finite. Then (x_n) converges to some x ∈ X. For every n the terms x_k with k ≥ n have a least upper bound y_n and a greatest lower bound z_n, both at distance at most Σ_(k≥n) d(x_k, x_(k+1)) from x_n, and x is the greatest lower bound of the y_n and the least upper bound of the z_n: x = ⨅_n ⨆_(k≥n) x_k = ⨆_n ⨅_(k≥n) x_k. In particular, this holds for every sequence (x_n) and x ∈ X with Σ_n d(x_n, x) finite.
- (b) Let C ⊆ X contain every least upper bound and every greatest lower bound, in X, of a sequence of elements of C. Then C is closed, and closed under ⊔ and ⊓.
- (c) Every increasing net in X with an upper bound in X converges, and its limit is the least upper bound of its terms. Dually, every decreasing net in X with a lower bound in X converges to the greatest lower bound of its terms. So X has Mathlib's `SupConvergenceClass` and `InfConvergenceClass`: every nonempty directed set s ⊆ X with a least upper bound a, as a net indexed by s, converges to a, and dually every nonempty codirected set with a greatest lower bound converges to it.

Route:

- (a) Put ε_n = Σ_(k≥n) d(x_k, x_(k+1)), which tends to 0 (`tendsto_sum_nat_add`). Form the joins j(n, k) = x_n ⊔ ⋯ ⊔ x_(n+k) of the route of 1.2, for (x_n) in place of (u_n). The bound found there reads d(j(n, k), j(n, k+1)) ≤ d(x_(n+k), x_(n+k+1)), so k ↦ j(n, k) is an increasing Cauchy sequence (`cauchySeq_of_dist_le_of_summable`), which converges to some y_n. Then y_n is the least upper bound of the x_k with k ≥ n by 1.1(c) (`isLUB_of_tendsto_atTop`), and d(x_n, y_n) ≤ ε_n (`dist_le_tsum_of_dist_le_of_tendsto₀`).
- So (y_n) decreases. As d(x_n, x_m) ≤ ε_n for n ≤ m, the triangle inequality gives d(y_n, y_m) ≤ 3ε_n, so (y_n) is a decreasing Cauchy sequence; let x be its limit. Then d(x_n, x) ≤ ε_n + d(y_n, x) tends to 0, and x is the greatest lower bound of the y_n by 1.1(c) (`isGLB_of_tendsto_atTop`).
- The same steps with ⊓ in place of ⊔ and the order reversed, using the bound for ⊓ in 1.1(a), give the z_n and show that their limit, which is again the limit x of (x_n), is their least upper bound.
- If Σ_n d(x_n, x) is finite, then d(x_n, x) tends to 0 (`Summable.tendsto_atTop_zero`), and d(x_n, x_(n+1)) ≤ d(x_n, x) + d(x, x_(n+1)) has a finite sum.
- (b) The sequence a, b, b, … has least upper bound a ⊔ b and greatest lower bound a ⊓ b. Let x lie in the closure of C, and choose x_n ∈ C with d(x_n, x) < 2^(−n) (`Metric.mem_closure_iff`). Then Σ_n d(x_n, x) is finite, so by (a) each y_n, the least upper bound of the sequence (x_(n+k))_(k≥0) of elements of C, lies in C, and x is the greatest lower bound of the sequence (y_n), so x ∈ C. So C contains its closure (`isClosed_of_closure_subset`).
- (c) For a ≤ b ≤ c in X, the sorting inequality at x = a, x′ = c and y = y′ = b reads d(a, b)^p + d(b, c)^p ≤ d(a, c)^p, as a ⊓ b = a, c ⊓ b = b, a ⊔ b = b, c ⊔ b = c and d(b, b)^p = 0 (`Real.zero_rpow`). Let (a_i) be an increasing net with an upper bound u. For i ≤ j this gives d(a_i, a_j)^p ≤ d(a_i, u)^p − d(a_j, u)^p, so i ↦ d(a_i, u)^p decreases; let m ≥ 0 be its infimum. Given ε > 0, choose i₀ with d(a_(i₀), u)^p < m + ε^p. For i ≥ i₀ then d(a_(i₀), a_i)^p < ε^p, so d(a_(i₀), a_i) < ε (`Real.rpow_le_rpow_iff`), and any two terms of index at least i₀ are within 2ε of each other.
- So the net is Cauchy (`Metric.cauchy_iff`; the filter of tails is proper, as the index preorder is nonempty and directed, `Filter.atTop_neBot_iff`). X is complete by 1.2, so the net converges (`cauchySeq_tendsto_of_complete`, which takes any preorder as index), and by 1.1(c) its limit is the least upper bound of its terms (`isLUB_of_tendsto_atTop`, for a nonempty directed preorder as index). The order dual of X with the same d satisfies the hypotheses of 1.3, as exchanging ⊓ and ⊔ leaves the sorting inequality unchanged and exchanges increasing and decreasing sequences, and this gives the dual statement.
- Let s ⊆ X have a least upper bound a. If s is empty or not directed, the filter of tails on s is trivial (`Filter.atTop_neBot_iff`), and there is nothing to show. Otherwise the inclusion of s is an increasing net with the upper bound a, so it converges to a least upper bound of s, which is a (`IsLUB.unique`). Greatest lower bounds are the same in the order dual (`OrderDual.infConvergenceClass`).

*Needs:* 1.1, 1.2; Mathlib `tendsto_sum_nat_add`, `cauchySeq_of_dist_le_of_summable`, `isLUB_of_tendsto_atTop`, `dist_le_tsum_of_dist_le_of_tendsto₀`, `isGLB_of_tendsto_atTop`, `Summable.tendsto_atTop_zero`, `Metric.mem_closure_iff`, `isClosed_of_closure_subset`, `Real.zero_rpow`, `Real.rpow_le_rpow_iff`, `IsDirectedOrder`, `Metric.cauchy_iff`, `Filter.atTop_neBot_iff`, `cauchySeq_tendsto_of_complete`, `IsLUB.unique`, `SupConvergenceClass`, `InfConvergenceClass`, `OrderDual.infConvergenceClass`.

**Checks.**

- *Summable steps, not summable distances.* On [0, 1] with d(s, t) = abs(s − t), a complete metric satisfying the sorting inequality of exponent 1 (1.1), let x_n = 1/(n + 1). Then Σ_n d(x_n, x_(n+1)) = 1, while Σ_n d(x_n, 0) is infinite. Here y_n = 1/(n + 1) and z_n = 0, and ⨅_n y_n = 0 = ⨆_n z_n = lim x_n, as (a) says. The particular case of (a) with Σ_n d(x_n, x) finite does not reach this sequence.
- *The sorting inequality is needed in (c).* Give the chain [0, 1] the metric with d(s, t) = 1 for s ≠ t. Its Cauchy sequences are eventually constant, so they converge. The set [0, 1/2), as an increasing net indexed by itself, has the upper bound 1 and the least upper bound 1/2, but every tail of it contains two points at distance 1, so it has no limit, and `SupConvergenceClass` fails. The sorting inequality fails at x = 0, x′ = 1 and y = y′ = 1/2 for every p > 0: the left side is 1 + 1 and the right side 1 + 0.

(The statements are this roadmap's; no source cited here states them.)

### Examples

Chains of reals with the distance abs(s − t), and in [0, 1] the sequence 1/(n + 1), whose steps have a finite sum though its distances to its limit do not. The subsets of a finite set of at least two elements with the symmetric-difference count, where the inequality holds for the exponent 1 and for no other. The four-element Boolean lattice with a skewed metric, the lattice of countably many atoms, and [0, 1] with the metric that puts distinct points at distance 1, where the inequality fails.

### Dependencies

1.1 uses Mathlib's topological lattices and order-closed topologies. 1.2 uses 1.1. 1.3 uses 1.1 and 1.2, and Mathlib's monotone convergence classes in (c).

## Layer 2: Isotone valuations

### 2.1 Relative ranks

Let val be an isotone valuation on a lattice L (Lean: `IsIsotoneValuation`). For all a, a′, b, b′, c, u ∈ L:

- (a) x ↦ val(u ⊓ x) is supermodular: val(u ⊓ a) + val(u ⊓ b) ≤ val(u ⊓ (a ⊔ b)) + val(u ⊓ (a ⊓ b)).
- (b) rel(a, b) ≥ 0 and rel(a, b) = val(a ⊔ b) − val(b). If a ≤ b then rel(a, b) = 0, and if b ≤ a then rel(a, b) = val(a) − val(b).
- (c) val(a) − val(b) = rel(a, b) − rel(b, a).
- (d) rel(a, c) ≤ rel(a, b) + rel(b, c).
- (e) rel is increasing in its first argument and decreasing in its second.
- (f) rel(a, b ⊓ b′) ≤ rel(a, b) + rel(a, b′). If L has a greatest element, then rel(a, ⨅_(i∈s) b_i) ≤ Σ_(i∈s) rel(a, b_i) for every finite family (b_i)_(i∈s).
- (g) If a ≤ b ⊔ c, then rel(a, c) ≤ rel(b, c). If a ⊓ b ≤ c, then rel(a, c) ≤ rel(a, b).
- (h) rel(a ⊓ a′, b ⊓ b′) + rel(a ⊔ a′, b ⊔ b′) ≤ rel(a, b) + rel(a′, b′). If L has a greatest element, then rel(⨅_(i∈s) a_i, ⨅_(i∈s) b_i) ≤ Σ_(i∈s) rel(a_i, b_i), and if L has a least element, then rel(⨆_(i∈s) a_i, ⨆_(i∈s) b_i) ≤ Σ_(i∈s) rel(a_i, b_i), for all finite families (a_i)_(i∈s) and (b_i)_(i∈s).

(V1) says that val and −val both satisfy Tau Ceti `TauCeti.IsSubmodular`. For a real-valued lattice, (b), (d) and (e) are stated in ContinuousRankLatticesAndFiltrations §1.1 and §1.2, part (a).

Route:

- (a) Apply (V1) to u ⊓ a and u ⊓ b. Their meet is u ⊓ a ⊓ b, and their join lies below u ⊓ (a ⊔ b), so (V2) bounds it.
- (b) (V2) for a ⊓ b ≤ a, and (V1) for a and b.
- (c) The definition, with a ⊓ b = b ⊓ a.
- (d) The claim is val(a ⊓ b) + val(b ⊓ c) ≤ val(b) + val(a ⊓ c). Apply (a) with u = b, then (V2) to b ⊓ (a ⊔ c) ≤ b and to b ⊓ a ⊓ c ≤ a ⊓ c.
- (e) From (d) and (b): rel(a, b) ≤ rel(a, a′) + rel(a′, b) = rel(a′, b) for a ≤ a′, and similarly in the second argument.
- (f) Apply (a) with u = a, and (V2) to a ⊓ (b ⊔ b′) ≤ a. The finite form follows by induction, the empty meet ⊤ giving rel(a, ⊤) = 0.
- (g) By (e) and (b), rel(a, c) ≤ rel(b ⊔ c, c) = rel(b, c), and rel(a, c) ≤ rel(a, a ⊓ b) = rel(a, b).
- (h) Use (V1) for a and a′. Then apply (V2) to (a ⊓ b) ⊔ (a′ ⊓ b′) ≤ (a ⊔ a′) ⊓ (b ⊔ b′), and (V1) to a ⊓ b and a′ ⊓ b′. Both terms on the left are nonnegative by (b), so each of rel(a ⊓ a′, b ⊓ b′) and rel(a ⊔ a′, b ⊔ b′) is at most rel(a, b) + rel(a′, b′). The finite forms follow by induction, the empty meets ⊤ giving rel(⊤, ⊤) = 0 and the empty joins ⊥ giving rel(⊥, ⊥) = 0.

*Needs:* Mathlib `Lattice`, `Finset.inf`, `Finset.sup`.

**Checks.**

- *Direction of rel.* On [0, 1] with val the identity, rel(0.7, 0.3) = 0.7 − 0.3 = 0.4 and rel(0.3, 0.7) = 0. So rel(a, b) measures how much of a lies outside b.
- *The pentagon.* Let 0 < a < c < 1 and 0 < b < 1, with b comparable with neither a nor c. Then a ⊔ b = c ⊔ b = 1 and a ⊓ b = c ⊓ b = 0.
  - The values 0, 1, 1, 1, 2 at 0, a, c, b, 1 satisfy (V1), since 2 + 0 = 1 + 1, and (V2). So an isotone valuation does not force modularity.
  - Here rel(c, a) = 1 − 1 = 0 although c ≰ a. So for isotone valuations, rel(a, b) = 0 does not imply a ≤ b (compare 3.1(b)).
- *(a) can be strict.* In the subspaces of K² with val the dimension, take three distinct lines and u = ℓ₃, a = ℓ₁, b = ℓ₂. The left side of (a) is 0 + 0, the right side val(ℓ₃) + val(0) = 1. In a distributive lattice, (a) is an equality, by (V1) applied to u ⊓ a and u ⊓ b.
- *(f) for lines.* rel(ℓ₃, ℓ₁ ⊓ ℓ₂) = rel(ℓ₃, 0) = 1, while rel(ℓ₃, ℓ₁) + rel(ℓ₃, ℓ₂) = 2. For K² in place of ℓ₃ both sides equal 2.

(LSABC26, Lib/ValuedLattice/Basic.lean: the class ValuedLattice, the theorem MetricLattice.val_inf_supermodular, the definition MetricLattice.relVal and the lemmas after it, up to relVal_finset_inf_le_sum. The finite forms in (h) are this roadmap's.) Classical comparison: isotone valuations (Loc10, Definition 3).

### 2.2 The rank pseudometric

Let val be an isotone valuation on a lattice L. For all a, a′, b, b′, c, u ∈ L:

- (a) rd(a, b) = val(a) + val(b) − 2·val(a ⊓ b) = rel(a, b) + rel(b, a), and rel(a, b) = rd(a ⊓ b, a). For a ≤ b, rd(a, b) = val(b) − val(a).
- (b) rd is a pseudometric on L. Lean: `IsIsotoneValuation.exists_pseudoMetricSpace`.
- (c) If (a ⊔ c) ⊓ b ≤ c ≤ a ⊔ b, then rd(a, c) + rd(c, b) = rd(a, b). This uses (V1) only.
- (d) If a′ ≤ a and a ⊓ b ≤ c, then rd(a, c) + rd(c, b) − rd(a, b) ≤ rd(a′, c) + rd(c, b) − rd(a′, b). So, under the hypothesis a ⊓ b ≤ c, replacing a by a smaller element can only enlarge the excess rd(a, c) + rd(c, b) − rd(a, b).
- (e) L with rd satisfies the sorting inequality of exponent 1: rd(a ⊓ a′, b ⊓ b′) + rd(a ⊔ a′, b ⊔ b′) ≤ rd(a, b) + rd(a′, b′). So 1.1(a) and 1.1(b) apply, and L with the pseudometric rd is a topological lattice. Lean: `IsIsotoneValuation.satisfiesSortingInequality`, for the inequality.
- (f) abs(val(a) − val(b)) ≤ rd(a, b), so val is 1-Lipschitz. Also rd(u ⊓ a, u ⊓ b) ≤ rd(a, b) and rd(u ⊔ a, u ⊔ b) ≤ rd(a, b).
- (g) Let (u_i) be a family in L, F a filter on its index set, and a ∈ L comparable with every u_i. Then u_i → a along F for rd exactly when val(u_i) → val(a) along F.
- (h) Let val′ be an isotone valuation on a lattice L′ with rank distance rd′. Let f : L → L′ be monotone with val′(f(a ⊔ b)) − val′(f(a ⊓ b)) ≤ rd(a, b) for all a, b. Then rd′(f(a), f(b)) ≤ rd(a, b). Also rel′(f(a), f(b)) ≤ rel(a, b), for the relative rank rel′ of val′. The hypothesis on f is equivalent to val′(f(a)) − val′(f(b)) ≤ val(a) − val(b) whenever b ≤ a.
- (i) For every real k, the function k − val is an isotone valuation on the order dual of L. Its rank distance is rd, and its relative rank at (a, b) is rel(b, a).
- (j) Let val′ and rd′ be as in (h), with relative rank rel′, and let f : L → L′ satisfy val′∘f = val and preserve ⊓, or preserve ⊔. Then rel′(f(a), f(b)) = rel(a, b) and rd′(f(a), f(b)) = rd(a, b), so f is an isometry for the pseudometrics of (b) (Mathlib `Isometry`).
- (k) Let (L_i)_(i∈I) be a finite family of lattices with isotone valuations val_i, relative ranks rel_i and rank distances rd_i, and give the product ∏_(i∈I) L_i the coordinatewise order, ⊔ and ⊓ (Mathlib `Pi.instLattice`). Then x ↦ Σ_(i∈I) val_i(x_i) is an isotone valuation on it, whose relative rank and rank distance at (x, y) are Σ_(i∈I) rel_i(x_i, y_i) and Σ_(i∈I) rd_i(x_i, y_i). The product is complete for this rank distance when every L_i is complete for rd_i. This rank distance is not the distance of Mathlib's product instance `pseudoMetricSpacePi`, which is the maximum of the rd_i(x_i, y_i) (`dist_pi_def`), but a different distance, uniformly equivalent to it, as the maximum is at most the sum and the sum at most the number of indices times the maximum. It is the distance of Mathlib's `PiLp 1` (`PiLp.dist_eq_sum`, at exponent 1), a copy of the product that carries no lattice structure.
- (l) Let b ≤ a. On the interval [b, a], with the order, ⊔ and ⊓ of L (Mathlib `Set.Icc.lattice`), val − val(b) is an isotone valuation that vanishes at b, and its relative rank and rank distance are the restrictions of rel and rd. The map u ↦ (u ⊓ a) ⊔ b, from L onto [b, a], is the identity on [b, a] and 1-Lipschitz for rd, and [b, a] is complete for rd when L is. If L is a metric lattice, so is [b, a], with the positive valuation val − val(b). For a continuous rank lattice, the interval and this map are those of ContinuousRankLatticesAndFiltrations §1.3(e).

For a real-valued lattice, (b), (e) and the bound in (f) are stated in ContinuousRankLatticesAndFiltrations §1.2, parts (b) and (c).

Route:

- (a) (V1) for a and b. The last two formulas are the definitions with a ⊓ b = a and a ⊔ b = b.
- (b) rd(a, a) = 0 and rd is symmetric. It is nonnegative by (a) and 2.1(b), and the triangle inequality follows from (a) and 2.1(d) applied to both relative ranks.
- (c) The meet of a ⊔ c and b is c ⊓ b, and their join is a ⊔ b. Apply (V1) to the pairs (a ⊔ c, b), (a, c) and (a, b), and the first formula of (a).
- (d) By (a), the right side minus the left side is 2·(rel(a ⊓ c, a′) − rel(a ⊓ b, a′)). This is nonnegative by 2.1(e), as a ⊓ b ≤ a ⊓ c.
- (e) By (a), add 2.1(h) for (a, b, a′, b′) and for (b, a, b′, a′).
- (f) 2.1(c), 2.1(b) and (a) give the first claim. The second is 1.1(a) with x = x′ = u.
- (g) For comparable u_i and a, rd(u_i, a) = abs(val(u_i) − val(a)) by (a).
- (h) f(a ⊓ b) ≤ f(a) ⊓ f(b) and f(a) ⊔ f(b) ≤ f(a ⊔ b). So (V2) in L′ gives rd′(f(a), f(b)) ≤ val′(f(a ⊔ b)) − val′(f(a ⊓ b)).
- (h), relative ranks. The hypothesis for the pair (a ⊔ b, b), whose join is a ⊔ b and whose meet is b, reads val′(f(a ⊔ b)) − val′(f(b)) ≤ rd(a ⊔ b, b) = rel(a, b), by (a) and 2.1(b). By 2.1(b) in L′ and (V2), rel′(f(a), f(b)) = val′(f(a) ⊔ f(b)) − val′(f(b)) ≤ val′(f(a ⊔ b)) − val′(f(b)). For the equivalence: for b ≤ a, rd(a, b) = val(a) − val(b) by (a); conversely, the condition for the pair a ⊓ b ≤ a ⊔ b is the hypothesis at a, b.
- (i) (V1) is symmetric in ⊔ and ⊓, and it survives negation and adding a constant. In the dual the meet of a and b is a ⊔ b, so the new relative rank is val(a ⊔ b) − val(a) = rel(b, a), by 2.1(b).
- (j) If f preserves ⊓, then rel′(f(a), f(b)) = val′(f(a)) − val′(f(a ⊓ b)) = rel(a, b). If f preserves ⊔, the second formula of 2.1(b), in L′ and in L, gives rel′(f(a), f(b)) = val′(f(a ⊔ b)) − val′(f(b)) = rel(a, b). In both cases (a), in L′ and in L, gives rd′(f(a), f(b)) = rel′(f(a), f(b)) + rel′(f(b), f(a)) = rd(a, b) (`Isometry.of_dist_eq`).
- (k) ⊔ and ⊓ act coordinatewise, so (V1) and (V2) hold for the sum, term by term, and rel and rd are the sums of the rel_i and the rd_i. As rd_i ≤ Σ_(j∈I) rd_j, a Cauchy sequence (x^n) of the product has Cauchy coordinates (`LipschitzWith.cauchySeq_comp`). If every L_i is complete, they converge to some z_i (`cauchySeq_tendsto_of_complete`), and Σ_(i∈I) rd_i(x^n_i, z_i) → 0 (`tendsto_finsetSum`), so x^n converges to z (`Metric.complete_of_cauchySeq_tendsto`).
- (l) b ≤ u, v ≤ a gives b ≤ u ⊓ v and u ⊔ v ≤ a. (V1) and (V2) restrict to [b, a] and survive subtracting the constant val(b), which cancels in rel and rd. The map is the identity on [b, a], as (u ⊓ a) ⊔ b = u ⊔ b = u for b ≤ u ≤ a, and it is 1-Lipschitz by the second claim of (f), applied to the meet with a and then to the join with b. A Cauchy sequence in [b, a] converges in L to some z when L is complete, hence, the map being 1-Lipschitz and fixing its terms, to (z ⊓ a) ⊔ b ∈ [b, a] (`Metric.complete_of_cauchySeq_tendsto`). A metric on L restricts to a metric on [b, a], and a strictly increasing val stays strictly increasing there.

*Needs:* 1.1, 2.1; Mathlib `PseudoMetricSpace`, `LipschitzWith`, `OrderDual`, `Isometry`, `Isometry.of_dist_eq`, `Pi.instLattice`, `pseudoMetricSpacePi`, `dist_pi_def`, `PiLp`, `PiLp.dist_eq_sum`, `Set.Icc.lattice`, `LipschitzWith.cauchySeq_comp`, `cauchySeq_tendsto_of_complete`, `tendsto_finsetSum`, `Metric.complete_of_cauchySeq_tendsto`.

**Checks.**

- *A pseudometric, not a metric.* For the isotone valuation on the pentagon (2.1, Checks), rd(a, c) = val(c) − val(a) = 0 with a ≠ c, while rd(a, b) = 2 − 0 = 2.
- *The triangle equality (c) and its hypothesis.* In the subspaces of K² with val the dimension:
  - a = ℓ₁, b = ℓ₂ and c = 0 meet the hypotheses of (c), and rd(ℓ₁, 0) + rd(0, ℓ₂) = 1 + 1 = 2 = rd(ℓ₁, ℓ₂);
  - for c = ℓ₃ the hypothesis fails, as (ℓ₁ ⊔ ℓ₃) ⊓ ℓ₂ = ℓ₂ ≰ ℓ₃, and rd(ℓ₁, ℓ₃) + rd(ℓ₃, ℓ₂) = 4 ≠ 2.
- *The defect in (d) and its hypothesis.* In the same lattice:
  - with a = c = K², b = ℓ₂ and a′ = 0, the defect rises from 0 + 1 − 1 = 0 to rd(0, K²) + rd(K², ℓ₂) − rd(0, ℓ₂) = 2 + 1 − 1 = 2;
  - with a = K², b = ℓ₂, c = ℓ₁ and a′ = ℓ₁, where a ⊓ b = ℓ₂ ≰ ℓ₁, it falls from 1 + 2 − 1 = 2 to 0 + 2 − 2 = 0. So the hypothesis a ⊓ b ≤ c is needed.
- *Comparability is needed in (g).* The constant family ℓ₂ has val(ℓ₂) = val(ℓ₁) = 1, but rd(ℓ₂, ℓ₁) = 2.
- *Monotonicity is needed for rel in (h).* On the chain 0 < 1 with val the identity, the map f exchanging 0 and 1 meets the inequality of (h), as val(f(1)) − val(f(0)) = −1 ≤ 1 = rd(0, 1). Yet rel(f(0), f(1)) = rel(1, 0) = 1 > 0 = rel(0, 1).
- *The dual, with numbers.* On [0, 1] with val the identity and k = 1, the dual valuation takes 0.7 at 0.3 and 0.3 at 0.7. Its relative rank at (0.3, 0.7) is 0.7 − 0.3 = 0.4 = rel(0.7, 0.3), and the rank distance of 0.3 and 0.7 is 0.4 for both.
- *Sets of finite measure.* For a measure μ, the sets of finite measure (Tau Ceti `TauCeti.FiniteMeasuredSets μ`) with val the real measure carry an isotone valuation. Here rd(s, t) = μ(s ∪ t) − μ(s ∩ t) = μ(s △ t) is the Tau Ceti distance (`TauCeti.FiniteMeasuredSets.dist_def`). Two sets that differ by a nonempty null set are distinct points at distance 0.
- *Maps that keep val, in (j).* In the subspaces of K²:
  - The map that fixes 0 and K² and sends every line to ℓ₁ is monotone and keeps val, but it preserves neither ⊔ nor ⊓, and it sends ℓ₂ and ℓ₃, at rank distance 2, to one point.
  - One of ⊔ and ⊓ suffices. Let L′ be the lattice 0 < u, v < w < t with u and v incomparable, so that u ⊔ v = w and u ⊓ v = 0, and let val′ take the values 0, 1, 1, 2, 2 there. It is an isotone valuation, as 2 + 0 = 1 + 1, and not strictly increasing. On the sublattice {0, ℓ₁, ℓ₂, K²}, the map sending 0, ℓ₁, ℓ₂, K² to 0, u, v, t keeps val and preserves ⊓, but not ⊔, as ℓ₁ ⊔ ℓ₂ = K² goes to t ≠ w = u ⊔ v. As (j) says, rd′(u, v) = val′(w) − val′(0) = 2 = rd(ℓ₁, ℓ₂), and rd′(u, t) = 1 = rd(ℓ₁, K²).

(LSABC26, Lib/ValuedLattice/Basic.lean: the theorems dist_of_le, tendsto_iff_tendsto_val, dist_eq_val_add_sub, dist_add_dist_eq, dist_add_dist_sub_le, relVal_eq_dist, dist_eq_relVal_add_relVal, lipschitzWith_val, lipschitzWith_inf and dist_apply_le_of_val_sub_le, the instance of IsSortingLattice at exponent 1, and the order-dual instance. They are stated there for metric lattices, and their routes use only (V1) and (V2). The instance CompleteMetricLattice (Iic S) of the same file is the case [⊥, S] of (l), stated there for complete metric lattices. The claims on relative ranks and the equivalence in (h), and (j), (k) and the rest of (l), are this roadmap's.) Classical comparison: the valuation pseudometric of a distributive lattice (Loc10, Lemma 4).

### 2.3 Isotone valuations vanishing at the bottom

Let L have a least element ⊥, and let val be an isotone valuation with val(⊥) = 0. Then:

- (a) val(a) ≥ 0, and val(a) ≤ val(⊤) when L has a greatest element.
- (b) val(a ⊔ b) ≤ val(a) + val(b), and val(⨆_(i∈s) a_i) ≤ Σ_(i∈s) val(a_i) for every finite family.
- (c) rel(a, b) ≤ rel(a, c ⊔ b) + val(c).
- (d) If a ⊓ b = ⊥, that is, if a and b are disjoint (Mathlib `Disjoint`, `disjoint_iff`), then val(a ⊔ b) = val(a) + val(b). Conversely, val(a ⊔ b) = val(a) + val(b) gives val(a ⊓ b) = 0, hence a ⊓ b = ⊥ when ⊥ is the only element of value 0, as it is for a positive valuation. Let L also have a greatest element ⊤. If a and b are complements (Mathlib `IsCompl`: a ⊓ b = ⊥ and a ⊔ b = ⊤), then val(a) + val(b) = val(⊤). If ⊥ is the only element of value 0 and a ⊔ b = ⊤, then a and b are complements exactly when val(a) + val(b) = val(⊤). This uses (V1) and val(⊥) = 0 only.

For a continuous rank lattice, (a) is the remark after the theorem of ContinuousRankLatticesAndFiltrations §1.1.

Route:

- (a) is (V2).
- (b) (V1) and val(a ⊓ b) ≥ 0. The finite form is `Finset.apply_sup_le_sum`, with val(⊥) = 0 and the bound for two elements.
- (c) rel(a, b) ≤ rel(a, c ⊔ b) + rel(c ⊔ b, b) by 2.1(d). By 2.1(b), rel(c ⊔ b, b) = rel(c, b) = val(c) − val(c ⊓ b), which is at most val(c) by (a).
- (d) (V1) for a and b reads val(a ⊔ b) + val(a ⊓ b) = val(a) + val(b), and val(⊥) = 0. A positive valuation has val(c) > val(⊥) = 0 for ⊥ < c. For complements, a ⊔ b = ⊤ and a ⊓ b = ⊥. Conversely, if a ⊔ b = ⊤ and val(a) + val(b) = val(⊤) = val(a ⊔ b), the first part gives a ⊓ b = ⊥.

*Needs:* 2.1; Mathlib `OrderBot`, `Finset.sup`, `Finset.apply_sup_le_sum`, `Disjoint`, `disjoint_iff`, `IsCompl`.

**Checks.** The last Check also uses the sets of finite measure of 2.2, Checks; 2.3 itself does not.

- *(b) and (c) on lines.* For three distinct lines in K², val(ℓ₁ ⊔ ℓ₂ ⊔ ℓ₃) = 2 < 3 = Σ val(ℓ_i). With a = c = ℓ₁ and b = ℓ₂, (c) reads 1 ≤ 0 + 1, an equality.
- *val(⊥) = 0 is needed.* On the chain 0 < 1 with val(0) = −1 and val(1) = 0, (b) fails at a = b = 0: val(0) = −1 > −2 = val(0) + val(0).
- *A nonzero element of value 0, in (d).* For the sets of finite measure of Lebesgue measure on ℝ (2.2, Checks), ∅ is the least element, and λ([0, 1] ∪ [1, 2]) = 2 = λ([0, 1]) + λ([1, 2]). Yet [0, 1] ∩ [1, 2] = {1} ≠ ∅, a set of measure 0.

(LSABC26, Lib/ValuedLattice/Basic.lean: CompleteMetricLattice.val_nonneg, val_le_val_top, val_sup_le, val_finset_sup_le_sum and relVal_le_relVal_sup_add_val. They are stated there for complete metric lattices, and their routes use only (V1), (V2) and val(⊥) = 0. The statement (d) is this roadmap's.)

### Examples

The pentagon with the values 0, 1, 1, 1, 2, an isotone valuation on a non-modular lattice. The lattice 0 < u, v < w < t with the values 0, 1, 1, 2, 2, an isotone valuation that is not strictly increasing. The subspaces of K² with the dimension. The sets of finite measure of a measure, with the real measure. Chains of reals.

### Dependencies

2.1 uses only lattice theory. 2.2 uses 1.1 and 2.1. 2.3 uses 2.1.

## Layer 3: Positive valuations and metric lattices

### 3.1 Metric lattices

Let val satisfy (V1) on a lattice L. Then rd is a metric on L exactly when val is strictly increasing. So a metric lattice is the same as a lattice with a positive valuation, its metric being rd. Lean: `IsPositiveValuation` for positive valuations, and `strictMono_iff_exists_metricSpace` for the equivalence. In a metric lattice:

- (a) If a ≤ b and val(b) ≤ val(a), then a = b. In particular, if L has ⊥ with val(⊥) = 0, then val(a) ≤ 0 forces a = ⊥. If L has ⊤, then val(⊤) ≤ val(a) forces a = ⊤.
- (b) rel(a, b) ≤ 0 holds exactly when a ≤ b. Then rel(a, b) = 0.
- (c) For every real k, k − val is a positive valuation on the order dual of L. The order dual with the same metric is a metric lattice, and its metric is complete exactly when that of L is.
- (d) Let val′ be any real function on a lattice L′, and f : L → L′ a map with val′∘f = val that preserves ⊓, or preserves ⊔. Then f is injective, and f(a) ≤ f(b) holds exactly when a ≤ b. This uses only that val is strictly increasing.
- (e) If every val_i in 2.2(k) is a positive valuation, so is x ↦ Σ_(i∈I) val_i(x_i) on ∏_(i∈I) L_i. So the product, with the metric Σ_(i∈I) rd_i(x_i, y_i) of 2.2(k), is a metric lattice, whose metric is complete when that of every L_i is.

For a real-valued lattice, the metric and the facts on rel are stated in ContinuousRankLatticesAndFiltrations §1.1 and §1.2, part (b).

Route:

- If val is strictly increasing, it is increasing, so rd is a pseudometric (2.2(b)). If rd(a, b) = 0, then a ⊓ b ≤ a ⊔ b have equal values, so a ⊓ b = a ⊔ b and a = b.
- Conversely, let rd be a metric and a < b. Then val(b) − val(a) = rd(a, b) > 0.
- (a) rd(a, b) = val(b) − val(a) ≤ 0.
- (b) Apply (a) to a ⊓ b ≤ a. The converse is 2.1(b).
- (c) 2.2(i), with the same metric.
- (d) Let f preserve ⊓, and f(a) ≤ f(b). Then f(a ⊓ b) = f(a) ⊓ f(b) = f(a), so val(a ⊓ b) = val′(f(a ⊓ b)) = val′(f(a)) = val(a). As a ⊓ b ≤ a and val is strictly increasing, a ⊓ b = a, that is, a ≤ b. If f preserves ⊔, then f(a) ≤ f(b) gives f(a ⊔ b) = f(b) in the same way, so val(a ⊔ b) = val(b) and a ⊔ b = b. Conversely, f is monotone, as it preserves ⊓ or ⊔. If f(a) = f(b), this gives a ≤ b and b ≤ a, so f is injective.
- (e) If x < y in the product, then x_i ≤ y_i for every i and x_j ≠ y_j for some j, so val_i(x_i) ≤ val_i(y_i) for every i, strictly for i = j. By 2.2(k) the sum is an isotone valuation with rank distance Σ_(i∈I) rd_i(x_i, y_i), which is a metric by the first part, and complete when every L_i is.

*Needs:* 2.1, 2.2; Mathlib `MetricSpace`, `StrictMono`.

**Checks.**

- *Chains.* On a chain every function satisfies (V1), since {a ⊔ b, a ⊓ b} = {a, b}. So the chain 0 < 1 < 2 < 3 with values 0, 1/2, 2, 3 is a metric lattice, with rd(1, 3) = 3 − 1/2 = 5/2.
- *The direction of monotonicity.* On the chain 0 < 1, the decreasing function with val(0) = 1 and val(1) = 0 satisfies (V1). But rd(0, 1) = val(1) − val(0) = −1, so rd is not a metric.
- *Not distributive.* The subspaces of 𝔽₂² (0, three lines ℓ₁, ℓ₂, ℓ₃, and 𝔽₂²) with the dimension form a metric lattice. In it ℓ₁ ⊓ (ℓ₂ ⊔ ℓ₃) = ℓ₁ but (ℓ₁ ⊓ ℓ₂) ⊔ (ℓ₁ ⊓ ℓ₃) = 0, and two distinct lines are at distance 2.
- *In (d), val must be strictly increasing, and val′ need not be a valuation.* Map the pentagon with the values 0, 1, 1, 1, 2 of 2.1, Checks, to the subspaces of K², sending 0, a, c, b, 1 to 0, ℓ₁, ℓ₁, ℓ₂, K². This map preserves ⊔ and ⊓ and keeps val, and the dimension is strictly increasing, but a and c have the same image. And the map from {0, ℓ₁, ℓ₂, K²}, with the dimension, to the lattice 0 < u, v < w < t of 2.2, Checks, is injective and order reflecting, as (d) says, whatever value val′ takes at w, which is not in the image. With val′(w) = 7 and the other values as there, val′ satisfies neither (V1), as 7 + 0 ≠ 1 + 1 at u and v, nor (V2), as w < t but 7 > 2.

(LSABC26, Lib/ValuedLattice/Basic.lean: the class MetricLattice, the theorems eq_of_le_of_val_le, relVal_nonpos_iff, CompleteMetricLattice.eq_bot_of_val_nonpos and CompleteMetricLattice.eq_top_of_val_top_le, and the order-dual instance. The statements (d) and (e) are this roadmap's.) The equivalence is not in LSABC26; it is classical: Loc10, Lemma 4, part 2, states it for isotone valuations on distributive lattices and attributes it to Birkhoff. Positive valuations: Loc10, Definition 3.

### 3.2 Modularity

Let L be a lattice, M a preordered set with a right-cancellative addition (Mathlib `IsRightCancelAdd`: s + u = t + u implies s = t), and f : L → M a map with f(a ⊔ b) + f(a ⊓ b) = f(a) + f(b) for all a, b ∈ L. Let x ≤ z be such that f is strictly increasing on the interval [x, z]. Then (x ⊔ y) ⊓ z = x ⊔ (y ⊓ z) for every y ∈ L. If f is strictly increasing on all of L, then L is modular; this case is Tau Ceti `StrictMono.isModularLattice`. A function val with (V1) is the case M = ℝ and f = val. In particular, a lattice that carries a positive valuation is modular (Mathlib `IsModularLattice`): x ≤ z implies (x ⊔ y) ⊓ z = x ⊔ (y ⊓ z). For a real-valued lattice, this is the theorem of ContinuousRankLatticesAndFiltrations §1.1. Lean: `sup_inf_eq_of_strictMonoOn_Icc`.

Route. Let x ≤ z, and put u = x ⊔ (y ⊓ z) and v = (x ⊔ y) ⊓ z, so u ≤ v. Both u ⊔ y and v ⊔ y equal x ⊔ y, and both u ⊓ y and v ⊓ y equal y ⊓ z. So the identity for the pairs (u, y) and (v, y) gives f(u) + f(y) = f(v) + f(y), and cancellation gives f(u) = f(v). Both u and v lie in [x, z], where f is strictly increasing, so u = v. A function strictly increasing on all of L, such as a positive valuation, is so on every interval.

*Needs:* Mathlib `IsModularLattice`, `IsRightCancelAdd`.

**Checks.** The first and the third Check also use the isotone valuation of 2.1, Checks, and the fourth the pentagon defined there; 3.2 itself does not.

- *The pentagon.* There (V1) forces val(a) = val(c) although a < c, so the pentagon carries no positive valuation. It is not modular: (a ⊔ b) ⊓ c = c but a ⊔ (b ⊓ c) = a. It does carry the isotone valuation of 2.1, Checks, so modularity needs strict increase.
- *Subgroups of ℤ.* This lattice is modular, and it carries the positive valuation val(nℤ) = Σ_p 2^(−p)·2^(−v_p(n)) for n ≥ 1 and val(0) = 0, summed over the primes p, with v_p the p-adic valuation. This valuation is from the Checks of ContinuousRankLatticesAndFiltrations §1.1.
- *Strictness on [x, z] is what is used.* Order the product of the pentagon with the chain 0 < 1 coordinatewise, and let val(p, i) be the value of p under the isotone valuation of 2.1, Checks, plus i. It satisfies (V1), but the lattice is not modular and val is not strictly increasing. On [(a, 0), (a, 1)] val is strictly increasing, and at x = (a, 0), z = (a, 1) both sides of the identity equal (a, j) for every y = (p, j). On [(a, 0), (c, 0)] it is not, and there the identity fails at y = (b, 0): the left side is (c, 0) and the right side (a, 0).
- *Cancellation is needed.* Give {0, 1, 2, 3} its usual order and the addition s ⊕ t = min(s + t, 3), which is not right-cancellative: 1 ⊕ 2 = 2 ⊕ 2. On the pentagon, the map f with values 0, 1, 2, 2, 3 at 0, a, c, b, 1 is strictly increasing and satisfies f(p ⊔ q) ⊕ f(p ⊓ q) = f(p) ⊕ f(q): this is clear for comparable p and q, and for the incomparable pairs, with join 1 and meet 0, both sides are 3. But the identity fails at x = a, z = c and y = b, as in the first Check.
- *Values outside ℝ.* The subsets of an uncountable set X carry no positive valuation: (V1) and strict increase would make the val({t}) − val(∅), t ∈ X, uncountably many positive numbers whose finite sums are at most val(X) − val(∅). But A ↦ 1_A, with values in the functions X → ℤ under the pointwise order and addition, satisfies the identity and is strictly increasing, so 3.2 applies at every x ≤ z.

(LSABC26, Lib/ValuedLattice/Basic.lean, the IsModularLattice instance of metric lattices. The form on one interval is this roadmap's.)

### 3.3 The metric lattice of an isotone valuation

Let val be an isotone valuation on a lattice L, and give L the pseudometric rd (2.2(b)). Let L̄ be the separation quotient (Mathlib `SeparationQuotient`), whose points are the classes of the relation rd(a, b) = 0, and let q : L → L̄ be the quotient map.

- (a) L̄ is a lattice whose operations are the classes of ⊔ and ⊓. The map q preserves ⊔ and ⊓ and is monotone.
- (b) q(a) ≤ q(b) exactly when rel(a, b) = 0, and q(a) = q(b) exactly when val(a ⊓ b) = val(a ⊔ b).
- (c) val descends to a positive valuation v̄ on L̄ with v̄∘q = val. The metric of L̄ is the rank distance of v̄, so L̄ is a metric lattice. It is complete exactly when L is complete for rd. Lean: `IsIsotoneValuation.exists_isPositiveValuation_separationQuotient`, for the descent of val and the metric in (a)–(c); it takes as a binder the topological-lattice structure of L that 2.2(e) and 1.1(b) provide, on which Tau Ceti's lattice structure of L̄ is built.
- (d) Let val′ be an isotone valuation on a lattice L′, with quotient map q′ : L′ → L̄′ and descended valuation v̄′ given by (a)–(c) for L′, and let f : L → L′ be monotone. Then f̄∘q = q′∘f for some map f̄ : L̄ → L̄′ exactly when val′(f(a)) = val′(f(b)) whenever a ≤ b and val(a) = val(b), and then f̄ is unique. This f̄ is monotone with v̄′∘f̄∘q = val′∘f, so v̄′∘f̄ = v̄ when val′∘f = val; it preserves ⊔ when f does, and ⊓ when f does. In two arguments: let L₁, L₂, L₃ be lattices with isotone valuations val₁, val₂, val₃ and quotient maps q₁, q₂, q₃, and g : L₁ × L₂ → L₃ a map such that, for all a ∈ L₁ and b ∈ L₂, both g(·, b) : L₁ → L₃ and g(a, ·) : L₂ → L₃ are monotone and satisfy the hypothesis above, for val₁ and val₃, respectively val₂ and val₃. Then ḡ(q₁(a), q₂(b)) = q₃(g(a, b)) for exactly one map ḡ : L̄₁ × L̄₂ → L̄₃, and ḡ is monotone. In particular, let M be a metric lattice with positive valuation w, and φ : L → M monotone with w∘φ = val. Then φ = φ̄∘q for exactly one map φ̄ : L̄ → M. This φ̄ is monotone with w∘φ̄ = v̄, and it preserves ⊔ and ⊓ when φ does.

Route:

- (a) By 2.2(e) and 1.1(b), L with rd is a topological lattice. Tau Ceti `SeparationQuotient.instLattice` gives the lattice, and `SeparationQuotient.mk_sup`, `SeparationQuotient.mk_inf` and `SeparationQuotient.monotone_mk` give the properties of q.
- (b) q(a) ≤ q(b) means q(a ⊓ b) = q(a), that is rd(a ⊓ b, a) = rel(a, b) = 0, by 2.2(a). And rd(a, b) = 0 means val(a ⊓ b) = val(a ⊔ b).
- (c) val is 1-Lipschitz (2.2(f)), so it is constant on classes and descends (`SeparationQuotient.lift`). (V1) passes to L̄ through q. The distance of q(a) and q(b) is rd(a, b) (`SeparationQuotient.dist_mk`), which is the rank distance of v̄ at q(a), q(b). By 3.1, v̄ is strictly increasing. Completeness is `SeparationQuotient.completeSpace_iff`.
- (d) Let q(a) = q(b). By (b), val(a ⊓ b) = val(a ⊔ b), so a, b and a ⊔ b have the same value by (V2). As f is monotone, f(a) ≤ f(a ⊔ b) ≥ f(b), and by the hypothesis these three have the same value of val′. So rd′(f(a), f(a ⊔ b)) = 0 = rd′(f(b), f(a ⊔ b)) by 2.2(a), where rd′ is the rank distance of val′, and q′(f(a)) = q′(f(b)). So q′∘f descends (`SeparationQuotient.lift`), and f̄ is unique as q is surjective (`SeparationQuotient.surjective_mk`). Conversely, if f̄ exists, a ≤ b and val(a) = val(b), then rd(a, b) = 0 by 2.2(a), so q′(f(a)) = f̄(q(a)) = f̄(q(b)) = q′(f(b)), and val′(f(a)) = val′(f(b)) by (c) for L′.
- (d), properties of f̄. If q(a) ≤ q(b), then q(a) = q(a) ⊓ q(b) = q(a ⊓ b) by (a), so f̄(q(a)) = q′(f(a ⊓ b)) ≤ q′(f(b)) = f̄(q(b)), as f and q′ are monotone. By (c) for L′, v̄′∘f̄∘q = v̄′∘q′∘f = val′∘f. When val′∘f = val, this is v̄∘q, and v̄′∘f̄ = v̄ as q is surjective. If f preserves ⊔, then f̄(q(a) ⊔ q(b)) = q′(f(a ⊔ b)) = q′(f(a) ⊔ f(b)) = f̄(q(a)) ⊔ f̄(q(b)), by (a) for q and for q′; ⊓ is the same.
- (d), two arguments. If q₁(a) = q₁(a′) and q₂(b) = q₂(b′), then q₃(g(a, b)) = q₃(g(a′, b)) = q₃(g(a′, b′)), by the above for g(·, b) and for g(a′, ·). So (a, b) ↦ q₃(g(a, b)) descends to a map ḡ (`SeparationQuotient.lift₂`), unique as q₁ and q₂ are surjective. For x = q₁(a) and y = q₂(b), the maps ḡ(·, y) and ḡ(x, ·) are those induced by g(·, b) and by g(a, ·), so they are monotone, and so is ḡ.
- (d), metric lattices. Take L′ = M and val′ = w, so that w∘φ = val gives the hypothesis. As w is positive, rd is a metric on M (3.1), so the quotient map q_M of M is a bijection. By (b) for M and 3.1(b), q_M(a) ≤ q_M(b) exactly when a ≤ b, so q_M is an order isomorphism, and w = v̄_M∘q_M for the descended valuation v̄_M, by (c). Put φ̄ = q_M⁻¹∘f̄, for the map f̄ induced by φ. Then φ̄∘q = q_M⁻¹∘q_M∘φ = φ, φ̄ is monotone, w∘φ̄ = v̄_M∘f̄ = v̄, and φ̄ preserves ⊔ and ⊓ when φ does, as f̄ does and order isomorphisms preserve them. It is unique as q is surjective.

*Needs:* 1.1, 2.2, 3.1; Mathlib `SeparationQuotient`, `SeparationQuotient.lift`, `SeparationQuotient.lift₂`, `SeparationQuotient.surjective_mk`, `SeparationQuotient.instMetricSpace`, `SeparationQuotient.dist_mk`, `SeparationQuotient.completeSpace_iff`; Tau Ceti `SeparationQuotient.instLattice`, `SeparationQuotient.mk_sup`, `SeparationQuotient.mk_inf`, `SeparationQuotient.monotone_mk`.

**Checks.**

- *The pentagon.* For the values 0, 1, 1, 1, 2 of 2.1, Checks, the classes are {0}, {a, c}, {b} and {1}. L̄ is the four-element Boolean lattice with values 0, 1, 1, 2.
- *Not the quotient by equal values.* The dimension on the subspaces of K² is positive, so L̄ = L, although the three lines have equal val. Identifying elements of equal val is not even compatible with ⊓: ℓ₁ ⊓ ℓ₁ = ℓ₁ but ℓ₁ ⊓ ℓ₂ = 0.
- *The measure algebra.* For the sets of finite measure of 2.2, Checks, L̄ is the measure algebra of ContinuousRankLatticesAndFiltrations §1.4(b). There (b) says that [s] ≤ [t] exactly when μ(s ∖ t) = rel(s, t) = 0.
- *A constant valuation.* On a nonempty lattice L, a constant function k is an isotone valuation with rd = 0, and L̄ is a point with v̄ = k. For empty L, L̄ is empty.
- *Maps that do not keep val, in (d).* Take the pentagon with the values 0, 1, 1, 1, 2 and the classes {0}, {a, c}, {b} and {1}, as in the first Check, and L′ = L.
  - Let f fix 0, a, c and 1 and send b to 1. It is monotone, and it preserves ⊔ but not ⊓, as f(a ⊓ b) = 0 ≠ a = f(a) ⊓ f(b). The only pair x < y with val(x) = val(y) is a < c, and val(f(a)) = val(f(c)) = 1. So (d) applies, although val(f(b)) = 2 ≠ 1 = val(b), and although val(a) = val(b) while val(f(a)) = 1 ≠ 2 = val(f(b)). The induced f̄ fixes q(0), q(a) and q(1) and sends q(b) to q(1). It preserves ⊔ but not ⊓, and v̄∘f̄ takes the values 0, 1, 2, 2 at q(0), q(a), q(b), q(1). The images f(a) = a and f(c) = c are distinct but lie in one class.
  - The map that fixes 0, c, b and 1 and sends a to 0 is monotone, but the images 0 and c of a < c have val 0 ≠ 1. It induces no map on L̄: q(a) = q(c), while 0 and c lie in different classes.
  - In two arguments, (x, y) ↦ x ⊔ y meets the hypothesis in each argument, by 2.2(f) and 2.2(a), and it induces the join of L̄, by (a). Yet val(a) = val(b), while val(a ⊔ a) = 1 ≠ 2 = val(a ⊔ b). So arguments of equal values that are not comparable need not give equal values, and (d) does not ask that they do.

(The formulation is this roadmap's; no source cited here states it. LSABC26 treats metric lattices only; the measure algebra is its guiding example, Lib/ValuedLattice/Basic.lean, module docstring.)

### Examples

Chains with strictly increasing functions. The subspaces of 𝔽₂² and of K² with the dimension. The pentagon, which carries an isotone but no positive valuation. The subgroups of ℤ. The measure algebra as the separation quotient of the sets of finite measure. The product of the pentagon with a two-element chain, with a modular function strictly increasing on some intervals only. The pentagon with values under a truncated addition, which is not cancellative. The subsets of an uncountable set, with their indicator functions as values.

### Dependencies

3.1 uses 2.1 and 2.2. 3.2 uses only lattice theory; its case of strict increase on all of L is Tau Ceti `StrictMono.isModularLattice`. 3.3 uses 1.1, 2.2 and 3.1, and Tau Ceti's lattice structure on separation quotients.

## Layer 4: Metric lattices with complete metric

### 4.1 Real-valued lattices are the metric lattices with complete metric

Let L be a metric lattice. Then val satisfies conditions (iii) and (iv) of ContinuousRankLatticesAndFiltrations §1.1, so that L is a real-valued lattice, exactly when the metric of L is complete. If L has ⊥ and ⊤, then L with val is a continuous rank lattice exactly when val(⊥) = 0 and the metric is complete. Lean: `IsPositiveValuation.isRealValuedLattice_iff_completeSpace`, for the first equivalence. By 2.2(l) and the second equivalence, for b ≤ a in a metric lattice whose metric is complete, with or without ⊥ and ⊤, the interval [b, a] with val − val(b) is a continuous rank lattice.

Route:

- If L is a real-valued lattice, its rank distance is complete (ContinuousRankLatticesAndFiltrations §1.3, part (c)).
- Conversely, assume completeness, and let (a_n) increase with val(a_n) bounded above. By 2.2(a), rd(a_n, a_m) = val(a_m) − val(a_n) for n ≤ m. Since val(a_n) converges, (a_n) is Cauchy; let b be its limit.
- The order is closed by 2.2(e) and 1.1(c). So b is the least upper bound of the a_n (`isLUB_of_tendsto_atTop`), in particular an upper bound, and val(a_n) → val(b) by 2.2(f). Decreasing sequences are the same in the order dual (3.1(c)).

*Needs:* 1.1, 2.2, 3.1; ContinuousRankLatticesAndFiltrations §§1.1 and 1.3; Mathlib `CompleteSpace`, `isLUB_of_tendsto_atTop`.

**Checks.** The second Check also uses the valuation of 3.2, Checks; 4.1 itself does not.

- *The rational chain.* ℚ ∩ [0, 1] with val the identity is a metric lattice with ⊥ and ⊤ and val(⊥) = 0, whose metric is not complete. Condition (iii) fails along the rational approximations of 1/√2.
- *Subgroups of ℤ.* Take the positive valuation of 3.2, Checks.
  - The chain 2ⁿℤ has rd(2ⁿℤ, 2ᵐℤ) = (2^(−n) − 2^(−m))/4 for n ≤ m, so it is Cauchy.
  - A limit would be its greatest lower bound 0. But val(2ⁿℤ) tends to Σ_(p odd) 2^(−p) > 0 = val(0).
  - So the metric is not complete, and by 4.1 one of (iii) and (iv) fails. The Checks of ContinuousRankLatticesAndFiltrations §1.1 show that (iii) holds and (iv) fails.
- *Order duals.* Let L be a continuous rank lattice. By 3.1(c) and 4.1, its order dual with val(⊤) − val is again a continuous rank lattice: its least element ⊤ has value 0, and its metric is that of L.
  - With −val instead, the least element has value −val(⊤). So the dual is a continuous rank lattice only when val(⊤) = 0, that is, when L is a point.
  - For [0, 1] with val the identity, the dual with 1 − val is [0, 1] again, through x ↦ 1 − x.
- *Finite lattices.* A Cauchy sequence in a finite metric space is eventually constant. So a finite lattice with a positive valuation vanishing at ⊥, such as the subspaces of 𝔽₂³ with the dimension, is a continuous rank lattice.

(The formulation of the equivalence is this roadmap's; no source cited here states it. LSABC26 calls a metric lattice with ⊥ and ⊤, val(⊥) = 0 and complete metric a complete metric lattice: Lib/ValuedLattice/Basic.lean, CompleteMetricLattice.)

### 4.2 Monotone nets

Let L be a metric lattice whose metric is complete; no ⊥ or ⊤ is assumed.

- (a) Every increasing net in L with val bounded above converges, and its limit is the least upper bound of its terms. Dually, every decreasing net with val bounded below converges to the greatest lower bound of its terms. Lean: `IsPositiveValuation.exists_isLUB_tendsto_of_monotone`, for increasing nets.
- (b) L has Mathlib's `SupConvergenceClass` and `InfConvergenceClass`. That is, for every set s with a least upper bound a, the inclusion of s, as a net indexed by s, converges to a, and dually for greatest lower bounds.
- (c) L with rd satisfies the hypotheses of 1.3, so 1.3 applies to it. In particular, x = ⨅_n ⨆_(k≥n) x_k = ⨆_n ⨅_(k≥n) x_k for every sequence (x_n)_(n≥0) in L and x ∈ L with Σ_n rd(x_n, x) finite. Also (b) is the case of 1.3(c) for L; (a) is not a case of 1.3(c), as it asks for an upper bound of val on the net, not of the net in L.

Mathlib's condition says nothing for a set that is empty or not directed, where the filter of tails is trivial. By 4.1 the lattices of this section are the real-valued lattices, and the existence of the least upper bound in (a), and of the greatest lower bound in its dual form, is ContinuousRankLatticesAndFiltrations §1.3, part (b); (a) adds the convergence of the net.

Route:

- (a) Let (u_i) increase with val(u_i) ≤ C, and let m be the supremum of the val(u_i). Given η > 0, choose n with val(u_n) > m − η/2. For j ≥ n, rd(u_j, u_n) = val(u_j) − val(u_n) < η/2 by 2.2(a).
- So the net is Cauchy, and it converges (`cauchySeq_tendsto_of_complete`, which takes any preorder as index). Its limit is the least upper bound of its terms by the closed order (2.2(e), 1.1(c), `isLUB_of_tendsto_atTop`). Decreasing nets are the same in the order dual (3.1(c)).
- (b) A nonempty directed set s with least upper bound a is an increasing net with val at most val(a), by (V2). So by (a) it converges to its least upper bound, which is a.
- (c) rd satisfies the sorting inequality of exponent 1 (2.2(e)), and the metric is complete. The particular case is that of 1.3(a), and 1.3(c) for X = L and d = rd is the statement of (b).

*Needs:* 1.1, 1.3, 2.2, 3.1; Mathlib `IsDirectedOrder`, `SupConvergenceClass`, `InfConvergenceClass`, `isLUB_of_tendsto_atTop`, `CompleteSpace`, `cauchySeq_tendsto_of_complete`.

**Checks.**

- *Completeness is needed.* In ℚ ∩ [0, 1] with val the identity, the rationals x with x² < 1/2 form a nonempty directed set with val bounded by 1. It has neither a least upper bound nor a limit.
- *Bounded val is needed.* ℕ with val(n) = n is a metric lattice whose metric is complete, as distinct points are at distance at least 1. The increasing net (n) has no limit.
- *A directed join in the measure algebra.* In the measure algebra of Lebesgue measure on [0, 1], the classes of [0, t] for t < 1/2 form an increasing net. Its limit is the class of [0, 1/2], at distance 1/2 − t.
- *Summability is needed in (c).* In the same measure algebra, let x_0 = ⊥, and let x_n be the class of [j·2^(−m), (j + 1)·2^(−m)] for n = 2^m + j with 0 ≤ j < 2^m. Then rd(x_n, ⊥) = 2^(−m) tends to 0, and Σ_n rd(x_n, ⊥) is infinite. For every n the x_k with k ≥ n include, for some m, the classes of all 2^m intervals [j·2^(−m), (j + 1)·2^(−m)], which cover [0, 1]. So their only upper bound is ⊤, and ⨅_n ⨆_(k≥n) x_k = ⊤ ≠ ⊥.

(LSABC26, Lib/ValuedLattice/Basic.lean: MetricLattice.exists_tendsto_of_antitone and MetricLattice.exists_tendsto_of_monotone, and the SupConvergenceClass and InfConvergenceClass instances. The statement (c) is this roadmap's.)

### 4.3 Joins of families in a continuous rank lattice

Let L be a continuous rank lattice with its complete-lattice structure, and (z_i) a family in L.

- (a) If Σ_(i∈F) val(z_i) ≤ C for every finite set F of indices, then val(⨆_i z_i) ≤ C.
- (b) For a sequence (z_n) with Σ_n val(z_n) finite, val(⨆_n z_n) ≤ Σ_n val(z_n).

Route. The joins of the finite subfamilies form a nonempty directed set with join ⨆_i z_i, and their values are at most C by 2.3(b). By ContinuousRankLatticesAndFiltrations §1.3, part (b), val(⨆_i z_i) is the supremum of these values. An empty family has join ⊥, of value 0, and the hypothesis at F = ∅ reads 0 ≤ C. Part (b) is (a) with C the sum.

*Needs:* 2.3; ContinuousRankLatticesAndFiltrations §§1.1 and 1.3.

**Checks.**

- *Countable subadditivity.* In the measure algebra of a finite measure μ, the join of countably many classes [A_n] is [⋃ A_n], and (b) is the countable subadditivity of μ.
- *Joins are not unions.* In the measure algebra of Lebesgue measure on [0, 1], the classes of the singletons {x}, x ∈ [0, 1], have val 0. So (a) with C = 0 makes their join ⊥, though the union of the singletons is [0, 1].
- *Overlap makes it strict.* For three distinct lines in K², val(ℓ₁ ⊔ ℓ₂ ⊔ ℓ₃) = 2 < 3.

(LSABC26, Lib/ValuedLattice/OuterMeasure.lean, CompleteMetricLattice.val_iSup_le.)

### Examples

The rational chain and the subgroups of ℤ, two metric lattices whose metrics are not complete. Finite lattices with a positive valuation. Directed families and singletons in the measure algebra of Lebesgue measure on [0, 1], and there a sequence of dyadic intervals that tends to ⊥ while the meet of the joins of its tails is ⊤. Order duals of continuous rank lattices.

### Dependencies

4.1 uses 1.1, 2.2 and 3.1, and ContinuousRankLatticesAndFiltrations §§1.1 and 1.3. 4.2 uses 1.1, 1.3, 2.2 and 3.1. 4.3 uses 2.3, and ContinuousRankLatticesAndFiltrations §§1.1 and 1.3.

## Layer 5: Closed sets

### 5.1 Closed sets and directed families

Let K be a preordered set with a topology having Mathlib's `InfConvergenceClass`. Then a closed set C ⊆ K contains every greatest lower bound of each nonempty codirected subset of C. Dually, under `SupConvergenceClass`, a closed set contains every least upper bound of each nonempty directed subset of it; that is, it is Mathlib `DirSupClosed`. In particular, if K is a complete lattice with a topology having Mathlib's `InfConvergenceClass`, then a closed set C ⊆ K contains the meet of every nonempty codirected subset of C. Dually, under `SupConvergenceClass`, a closed set contains the join of every nonempty directed subset.

- (a) Let K be a join-semilattice with a topology having `SupConvergenceClass`, and C ⊆ K a closed set closed under ⊔ (Mathlib `SupClosed`). Then C contains every least upper bound of each of its nonempty subsets. Dually, in a meet-semilattice with `InfConvergenceClass`, a closed set closed under ⊓ (`InfClosed`) contains every greatest lower bound of each of its nonempty subsets. In particular, if K is a complete lattice with `SupConvergenceClass`, a closed set closed under ⊔ contains the join of each of its nonempty subsets, and dually, under `InfConvergenceClass`, a closed set closed under ⊓ contains the meet of each of its nonempty subsets. Lean: `IsClosed.isLUB_mem_of_supClosed`, `IsClosed.isGLB_mem_of_infClosed`.
- (b) Let K be a complete lattice with a topology having both convergence classes. Then a closed set closed under ⊔ and ⊓ that contains ⊥ and ⊤ is a complete sublattice of K (Mathlib `CompleteSublattice`).
- (c) Let K be a complete lattice with a topology. Then K has `SupConvergenceClass` exactly when, for every set A ⊆ K, the joins of the finite subsets of A, ordered by inclusion, converge to the join of A. Dually, K has `InfConvergenceClass` exactly when, for every set A ⊆ K, the meets of the finite subsets of A converge to the meet of A.
- (d) Let K be a lattice with a metric as in 1.3. Then a set C ⊆ K is closed and closed under ⊔ and ⊓ exactly when it contains every least upper bound and every greatest lower bound, in K, of a sequence of elements of C.

Route. A nonempty codirected s ⊆ C, as a net indexed by itself, converges to each of its greatest lower bounds. So each of them lies in the closure of C, which is C (`IsClosed.mem_of_tendsto`). In a complete lattice the meet of s is its greatest lower bound.

- (a) Let A ⊆ C be nonempty with a least upper bound a. The joins of the nonempty finite subsets of A (Mathlib `supClosure`) lie in C, as C is closed under ⊔ (`supClosure_min`). They form a nonempty directed set (`SupClosed.directedOn`) with the same upper bounds as A, so a is its least upper bound too (`isLUB_supClosure`), and a ∈ C by the statement for directed sets. Meets are dual. In a complete lattice the join of A is its least upper bound.
- (b) By (a), C contains the join and the meet of each nonempty subset, and ⊥ and ⊤ are the join and the meet of the empty subset.
- (c) Under `SupConvergenceClass` the joins of the finite subsets of A converge to the join of A (`tendsto_finsetSup_iSup`). Conversely, suppose they do for every A, and let s be nonempty and directed with join a, and U a neighbourhood of a. Choose a finite F₀ ⊆ s such that every finite F with F₀ ⊆ F ⊆ s has its join in U, and an upper bound x₀ ∈ s of F₀. Every y ∈ s with x₀ ≤ y is the join of F₀ ∪ {y}, so it lies in U, and the inclusion of s converges to a. For s empty or not directed the filter of tails is trivial (`Filter.atTop_neBot_iff`), so there is nothing to show. Meets are dual, with `tendsto_finsetInf_iInf`.
- (d) A set that contains these bounds is closed and closed under ⊔ and ⊓ by 1.3(b). Conversely, K has both convergence classes by 1.3(c). So if C is closed and closed under ⊔ and ⊓, then by (a) it contains the least upper bound and the greatest lower bound of the set of terms of each of its sequences, a nonempty subset of C.

*Needs:* 1.3; Mathlib `CompleteLattice`, `InfConvergenceClass`, `SupConvergenceClass`, `IsClosed.mem_of_tendsto`, `DirSupClosed`, `SupClosed`, `InfClosed`, `supClosure`, `supClosure_min`, `SupClosed.directedOn`, `isLUB_supClosure`, `CompleteSublattice`, `tendsto_finsetSup_iSup`, `tendsto_finsetInf_iInf`, `Filter.atTop_neBot_iff`.

Instances are linear orders with their order topologies (Mathlib `LinearOrder.supConvergenceClass`, `LinearOrder.infConvergenceClass`) and, by 4.2, metric lattices whose metric is complete, continuous rank lattices with their rank distances among them. In a complete linear order every nonempty subset is codirected, and the case s = C is Mathlib's `IsClosed.sInf_mem`. In a linear order every set is closed under ⊔ and ⊓, and the case A = C of (a) is Mathlib's `IsLUB.mem_of_isClosed`.

**Checks.** The third Check also uses 4.1, 4.2(b) and ContinuousRankLatticesAndFiltrations §1.4(b); 5.1 itself does not.

- *Closedness is needed.* In [0, 1], the set (1/3, 2/3] is codirected, and its meet 1/3 does not lie in it.
- *Codirectedness is needed.* In the subspaces of 𝔽₂², whose rank distance is discrete (two distinct subspaces are at distance at least 1), so that every set is closed, the set {ℓ₁, ℓ₂} has meet 0, which does not lie in it.
- *Without a greatest element.* The measure algebra of Lebesgue measure on ℝ, the classes of sets of finite measure, is a real-valued lattice (ContinuousRankLatticesAndFiltrations §1.4(b)). By 4.1 and 4.2(b) it has both convergence classes, but it is not a complete lattice: the classes of [0, n] have no upper bound. The classes [A] with λ(A ∩ (−∞, 0)) = 0 form a closed set C, as [A] ↦ λ(A ∩ (−∞, 0)) is 1-Lipschitz for rd, and C is closed under ⊔ and ⊓. By (a), C contains the least upper bound of each nonempty subset of C that has one. For instance, the classes of the intervals [n, n + 2^(−n)], n ≥ 0, are not directed, and their least upper bound is the class of their union, of measure 2.
- *⊥ and ⊤ in (b).* In the subspaces of 𝔽₂², with the discrete topology, the set {ℓ₁} is closed, closed under ⊔ and ⊓, and contains the join and the meet of its only nonempty subset. But it does not contain the join 0 of its empty subset, so it is not a complete sublattice.
- *Beyond continuous rank lattices.* Let K be the set of all functions [0, 1] → [0, 1], with the pointwise order and the product topology, [0, 1] carrying its order topology. Its ⊔ and ⊓ are pointwise, hence continuous, and K has both convergence classes (Mathlib `LinearOrder.supConvergenceClass`, `LinearOrder.infConvergenceClass`, `Pi.supConvergenceClass`, `Pi.infConvergenceClass`).
  - The increasing functions form a closed set, closed under ⊔ and ⊓ and containing ⊥ and ⊤. By (b) it is a complete sublattice of K: pointwise joins and meets of increasing functions are increasing.
  - K carries no positive valuation, so it is not a continuous rank lattice for any val. The indicators e_t of the points t ∈ [0, 1] are pairwise disjoint, so (V1) and strict increase would make the val(e_t) − val(⊥) uncountably many positive numbers whose finite sums are at most val(⊤) − val(⊥), which is impossible.
- *(c) for a set that is not directed.* The subspaces of 𝔽₂², with the discrete topology, have both convergence classes, as a nonempty directed set of them has a greatest element. In them A = {ℓ₁, ℓ₂} is not directed, so the class says nothing about its inclusion. Its finite subsets have joins 0, ℓ₁, ℓ₂ and 𝔽₂², and for F ⊇ A the join is 𝔽₂², the join of A.
- *The discrete topology on [0, 1].* Give [0, 1] the discrete topology. For A = [0, 1/2) the joins of finite subsets are maxima, all below 1/2, so they do not converge to 1/2. By (c), `SupConvergenceClass` fails, as it does directly at the directed set A, whose inclusion never takes the value 1/2.

(LSABC26, Lib/ValuedLattice/Closure.lean, IsClosed.sInf_mem_of_directedOn, stated there for complete lattices. The form for preordered sets and (a)–(d) are this roadmap's.)

### 5.2 Minimal and maximal elements of closed sets

Let K be a preordered set with a topology having `InfConvergenceClass`, in which every nonempty chain has a greatest lower bound. Then below every element of a closed set C lies a minimal element of C. That is, for b ∈ C there is a ∈ C with a ≤ b and no element of C strictly below a. Dually, if K has `SupConvergenceClass` and every nonempty chain has a least upper bound, above every element of a closed set lies a maximal element of it. A complete lattice with `InfConvergenceClass` is an instance of the first, and one with `SupConvergenceClass` of the second. By 4.2, a metric lattice whose metric is complete is an instance of the first when val is bounded below, and of the second when val is bounded above: it has both classes by 4.2(b), and a nonempty chain, as a decreasing or an increasing net indexed by itself, has a greatest lower bound, respectively a least upper bound, by 4.2(a).

Route. Use Zorn's lemma (`zorn_ge_nonempty₀`, stated for preorders), which asks for a lower bound in C of each chain in C that contains an element. Such a chain is nonempty and codirected, and it has a greatest lower bound in K by hypothesis. Each of its greatest lower bounds lies in C by 5.1, and it is a lower bound of the chain. The dual uses `zorn_le_nonempty₀`.

*Needs:* 5.1; Mathlib `InfConvergenceClass`, `SupConvergenceClass`, `zorn_ge_nonempty₀`, `zorn_le_nonempty₀`, `Minimal`, `Maximal`.

**Checks.** The second and the third Check also use 2.2(f) and 3.1(a), and the third also 4.1, 4.2 and ContinuousRankLatticesAndFiltrations §1.4(b); 5.2 itself does not.

- *Closedness is needed.* In [0, 1], the set (1/3, 2/3] has no minimal element; its maximal element is 2/3.
- *Measure algebra.* In the measure algebra of Lebesgue measure on [0, 1], the set C of classes with val ≥ 1/2 is closed, as val is continuous (2.2(f)).
  - The minimal elements of C below [A] are the classes [B] ≤ [A] with λ(B) = 1/2. An element of C below such [B] has value 1/2, so it equals [B] by 3.1(a).
  - The only maximal element of C is ⊤.
- *Not a complete lattice.* The measure algebra of Lebesgue measure on ℝ, the classes of sets of finite measure, is a real-valued lattice whose rank distance is its metric (ContinuousRankLatticesAndFiltrations §1.4(b)), so its metric is complete by 4.1. It is not a complete lattice, but val ≥ 0, so by 4.2 it is an instance of the first statement. The set C of classes with val ≥ 1/2 is closed, as val is continuous (2.2(f)).
  - For [A] ∈ C, the minimal elements of C below [A] are the classes [B] ≤ [A] with λ(B) = 1/2. An element of C below such a [B] has value 1/2, so it equals [B] by 3.1(a). If instead [B] ∈ C and λ(B) > 1/2, then t ↦ λ(B ∩ (−∞, t]) is 1-Lipschitz and tends to 0 as t → −∞ and to λ(B) as t → ∞, so it takes the value 1/2 at some t; the class of B ∩ (−∞, t] lies in C and strictly below [B]. For B = A this gives a minimal element below [A] when λ(A) > 1/2, and [A] is one when λ(A) = 1/2.
  - Neither C nor the whole lattice, which is closed, has a maximal element: for n > λ(A), the class of A ∪ [0, n] lies above [A] and has val at least n > λ(A), so it is strictly above [A], and it lies in C when [A] does. So the conclusion of the second statement fails here, although the lattice has `SupConvergenceClass` (4.2(b)): the chain of the classes of [0, n] has no upper bound, as in the Checks of 5.1.
- *The hypothesis on chains is needed.* ℤ is a linear order, so with its order topology it has both convergence classes (5.1, Instances). The closed set ℤ has neither a minimal nor a maximal element, and the nonempty chain ℤ has neither a greatest lower bound nor a least upper bound.

(LSABC26, Lib/ValuedLattice/Closure.lean, CompleteMetricLattice.exists_minimal_of_isClosed, stated there for continuous rank lattices; its route uses only 5.1.)

### 5.3 Closed sublattices of a continuous rank lattice

Let L be a continuous rank lattice, and S a nonempty closed sublattice: a closed set that is closed under ⊔ and ⊓.

- (a) S contains the join and the meet of each of its nonempty subsets. In particular it has a least element s₀ and a greatest element s₁. This is the case K = L, C = S of 5.1(a).
- (b) S, with the restricted order and metric and with val − val(s₀), is a continuous rank lattice. If S contains ⊥ and ⊤, the ranking is val itself. Lean: `IsContinuousRankLattice.isContinuousRankLattice_of_isClosed`, for (a) at the meet s₀ and the join of S and for (b), in the form: S contains s₀ and its join, and S has a least and a greatest element for which S with val − val(s₀) is a continuous rank lattice. The constant val(s₀) does not affect conditions (i)–(iv); it gives the least element the value 0.
- (c) For every nonempty set A ⊆ L, the closure of the sublattice generated by A (Mathlib `latticeClosure`) is a closed sublattice. So (a) and (b) apply to it. This is the case K = L of 5.4(a). If the sublattice generated by A is distributive, so is its closure, by 5.4(b), as a metric space is Hausdorff.

For an interval S = [b, a], (b) is ContinuousRankLatticesAndFiltrations §1.3, part (e).

Route:

- (a) The metric of L is complete by 4.1, and L has the convergence classes by 4.2. So 5.1(a) applies, with K = L and C = S.
- (b) (V1) and strict increase restrict to S. The function val − val(s₀) vanishes at s₀, and its rank distance is rd. S is closed in a complete space, hence complete (`IsClosed.completeSpace_coe`), and 4.1 applies.
- (c) The sublattice generated by A is closed under ⊔ and ⊓. These are continuous (2.2(e), 1.1(b)), so its closure is closed under them too, by 5.4(a). For the distributive case, 5.4(b) applies.

*Needs:* 1.1, 2.2, 4.1, 4.2, 5.1, 5.4; ContinuousRankLatticesAndFiltrations §§1.1 and 1.3; Mathlib `Sublattice`, `latticeClosure`, `IsClosed.completeSpace_coe`.

**Checks.**

- *Closedness is needed.* In [0, 1], the set ℚ ∩ [0, 1] is a sublattice containing 0 and 1, but not a continuous rank lattice (4.1, Checks). Its closure [0, 1] is one.
- *A chain of intervals.* In the measure algebra of Lebesgue measure on [0, 1], the classes of [0, q] for rational q ∈ [0, 1] form a sublattice. Its closure is the set of classes of [0, t] for t ∈ [0, 1], a continuous rank lattice isomorphic to [0, 1].
- *A one-point sublattice.* For A = {ℓ₁} in the subspaces of 𝔽₂², S = {ℓ₁} and s₀ = s₁ = ℓ₁. With val − val(ℓ₁) = 0, S is a continuous rank lattice of total rank 0. With val itself the least element would have value 1, which is why (b) subtracts val(s₀).

(LSABC26, Lib/ValuedLattice/Closure.lean, CompleteMetricLattice.ofClosure, for a set containing ⊥ and ⊤.)

### 5.4 Closures in topological lattices

Let K be a lattice with a topology.

- (a) If ⊔ is continuous on K × K (Mathlib `ContinuousSup`), the closure of a set closed under ⊔ is closed under ⊔. Dually, if ⊓ is continuous (Mathlib `ContinuousInf`), the closure of a set closed under ⊓ is closed under ⊓. The first statement holds in every join-semilattice with a topology in which ⊔ is continuous, and the second in every meet-semilattice with a topology in which ⊓ is continuous. So if both are continuous (Mathlib `TopologicalLattice`), the closure of a set closed under ⊔ and ⊓ is again closed under ⊔ and ⊓.
- (b) Let ⊔ and ⊓ be continuous and the topology Hausdorff (Mathlib `T2Space`). Let ι be any index set, and T the sublattice of the functions (ι → K) → K, with the pointwise ⊔ and ⊓, generated by the coordinate maps p ↦ p(i) (Mathlib `latticeClosure`). For ι = {1, …, n} its members are the maps given by the lattice terms in n variables, the expressions built from x₁, …, xₙ with ⊔ and ⊓. Every member of T is continuous for the product topology. Let f, g ∈ T, and let C ⊆ K be any set. If f(c) = g(c) for every family c with all c(i) ∈ C, the same holds for every family with all c(i) in the closure of C. In particular, the closure of a distributive sublattice of K is distributive: if C is closed under ⊔ and ⊓ and x ⊓ (y ⊔ z) = (x ⊓ y) ⊔ (x ⊓ z) for all x, y, z ∈ C, the same holds for all x, y, z in the closure of C. Likewise, the closure of a modular sublattice of K is modular.

Route:

- (a) Let C be closed under ⊔, and x, y in its closure. As ⊔ is continuous on K × K and maps C × C into C, x ⊔ y lies in the closure of C (`map_mem_closure₂`). Meets are dual, and a set closed under ⊔ and ⊓ is the case of both.
- (b) The continuous functions (ι → K) → K form a sublattice (`Continuous.inf` and its dual) that contains the coordinate maps (`continuous_apply`), so every member of T is continuous (`latticeClosure_min`). For ι = {1, …, n}, the maps given by lattice terms form a sublattice that contains the coordinate maps, so they include T (`latticeClosure_min`), and each of them lies in T by induction on the term. The maps f and g agree on the set of families with all c(i) ∈ C, so they agree on its closure (`Set.EqOn.closure`, which uses that K is Hausdorff), and this closure is the set of families with all c(i) in the closure of C (`closure_pi_set`). A sublattice C is distributive exactly when x ⊓ (y ⊔ z) = (x ⊓ y) ⊔ (x ⊓ z) for all x, y, z ∈ C. It is modular exactly when ((x ⊓ z) ⊔ y) ⊓ z = (x ⊓ z) ⊔ (y ⊓ z) for all x, y, z ∈ C, as x ⊓ z ≤ z, and x ⊓ z = x when x ≤ z. For ι = {1, 2, 3}, the two sides of each identity, as maps of the family (x, y, z), are members of T, as T is a sublattice that contains the coordinate maps. The closure of a sublattice is a sublattice by (a), so the identity on it makes it distributive, respectively modular.

*Needs:* Mathlib `ContinuousSup`, `ContinuousInf`, `TopologicalLattice`, `SupClosed`, `InfClosed`, `map_mem_closure₂`, `T2Space`, `Set.EqOn.closure`, `closure_pi_set`, `continuous_apply`, `Continuous.inf`, `latticeClosure`, `latticeClosure_min`.

**Checks.** The last Check also uses the pentagon of 2.1, Checks; 5.4 itself does not.

- *A lattice without ⊥ and ⊤.* In ℝ² with the coordinatewise order and the usual topology, ⊔ and ⊓ are continuous. The rational points (q, q′) with q ≤ q′ form a sublattice, and its closure, the set of (u, v) with u ≤ v, is again closed under ⊔ and ⊓.
- *Closed under ⊔ only.* In the same ℝ², the rational points (q, q′) with q + q′ ≥ 0 form a set closed under ⊔ but not under ⊓, as (1, −1) ⊓ (−1, 1) = (−1, −1). By (a) its closure, the half-plane of (u, v) with u + v ≥ 0, is closed under ⊔.
- *Continuity is needed in (a).* Give the four-element Boolean lattice {⊥, a, b, ⊤} the topology whose open sets are ∅, {⊥, ⊤}, {a, b} and the whole lattice. The closure of the sublattice {a} is {a, b}, which contains neither a ⊔ b = ⊤ nor a ⊓ b = ⊥.
- *A Hausdorff topology is needed in (b).* Give the subspaces of 𝔽₂² the indiscrete topology, for which every map into them is continuous. The closure of the distributive sublattice {0} is the whole lattice, which is not distributive: ℓ₁ ⊓ (ℓ₂ ⊔ ℓ₃) = ℓ₁ but (ℓ₁ ⊓ ℓ₂) ⊔ (ℓ₁ ⊓ ℓ₃) = 0. In the same way, the pentagon with the indiscrete topology is the closure of the modular sublattice {0}, and it is not modular.

(LSABC26, Lib/ValuedLattice/Closure.lean, CompleteMetricLattice.ofClosure, whose lattice structure on the closure of a sublattice is (a) for a continuous rank lattice. The form of (a) for a general K, and (b), are this roadmap's.)

### Examples

Intervals and closures of chains in the measure algebra of Lebesgue measure on [0, 1]. The set of classes of measure at least 1/2 and its minimal elements. Finite lattices, in which every set is closed. Complete linear orders. The measure algebra of Lebesgue measure on ℝ, which has both convergence classes but is not a complete lattice. The increasing functions [0, 1] → [0, 1], a complete sublattice of a lattice without a positive valuation. [0, 1] with the discrete topology, which lacks the convergence classes. Sets closed under ⊔, or under ⊔ and ⊓, in ℝ² and their closures. Finite lattices with topologies that are not Hausdorff, where closures lose ⊔, ⊓, distributivity or modularity.

### Dependencies

5.1 uses Mathlib's monotone convergence classes, and 1.3 in (d). 5.2 uses 5.1. 5.3 uses 1.1, 2.2, 4.1, 4.2, 5.1 and 5.4, and ContinuousRankLatticesAndFiltrations §§1.1 and 1.3. 5.4 uses Mathlib's topological lattices.

## Layer 6: Val-preserving maps

### 6.1 Val-preserving maps

Let L and L′ be continuous rank lattices with ranks val and val′. A val-preserving map is a monotone f : L → L′ with val′∘f = val and f(⊤) = ⊤. Such a map need not preserve ⊔ or ⊓. Lean: `IsValPreserving`.

- (a) f(⊥) = ⊥ and val′(⊤) = val(⊤). For a monotone f with val′∘f = val, f(⊤) = ⊤ holds exactly when val′(⊤) = val(⊤).
- (b) f is strictly increasing, and 1-Lipschitz for the rank distances. In particular it is continuous.
- (c) Two val-preserving maps that agree on a dense subset of L are equal.
- (d) Identities and composites of val-preserving maps are val-preserving. If S is a closed sublattice of L containing ⊥ and ⊤, its inclusion is val-preserving (5.3(b)) and preserves ⊔ and ⊓.

Route:

- (a) val′(f(⊥)) = 0, so f(⊥) = ⊥ by 3.1(a). Also f(⊤) ≤ ⊤, and val′(f(⊤)) = val(⊤); so f(⊤) = ⊤ exactly when val′(⊤) = val(⊤), by 3.1(a).
- (b) a < b gives val(a) < val(b), so f(a) ≠ f(b). For the bound, apply 2.2(h): both sides of its hypothesis equal rd(a, b).
- (c) Continuity from (b), and `Continuous.ext_on`.
- (d) Direct.

*Needs:* 2.2, 3.1, 5.3; ContinuousRankLatticesAndFiltrations §1.1; Mathlib `Continuous.ext_on`.

**Checks.**

- *Neither joins nor meets.* On the subspaces of 𝔽₂², let f send every line to ℓ₁ and fix 0 and 𝔽₂². It is val-preserving. It sends ℓ₂ ⊔ ℓ₃ = 𝔽₂² to 𝔽₂² ≠ ℓ₁ = f(ℓ₂) ⊔ f(ℓ₃), and ℓ₂ ⊓ ℓ₃ = 0 to 0 ≠ ℓ₁ = f(ℓ₂) ⊓ f(ℓ₃). The map to the chain 0 < 1 < 2 that sends each subspace to its dimension is val-preserving too, and not injective.
- *Total ranks.* Take two-element chains ⊥ < ⊤. When both total ranks are 3, the identity is val-preserving. For the pairs of total ranks (3, 2) and (2, 3) no val-preserving map exists, by (a).
- *f(⊤) = ⊤ is needed for (a).* The inclusion of [0, 1] into [0, 2], both with val the identity, is monotone with val′∘f = val. But f(⊤) = 1 ≠ 2, and val′(⊤) = 2 ≠ 1 = val(⊤).

(LSABC26, Lib/ValuedLattice/Basic.lean, MetricLatticeHom and MetricLatticeHom.lipschitzWith.)

### 6.2 Extension from a dense sublattice

Let L and L′ be continuous rank lattices, and S a dense sublattice of L: a set closed under ⊔ and ⊓ whose closure is L. Let g : S → L′ be monotone with val′(g(a)) = val(a) for a ∈ S, and suppose val′(⊤) ≤ val(⊤). Then exactly one val-preserving map f : L → L′ agrees with g on S. The reverse inequality val(⊤) ≤ val′(⊤) follows from the other hypotheses, so the last hypothesis amounts to val′(⊤) = val(⊤). Lean: `existsUnique_isValPreserving_extension`.

Route:

- *g is 1-Lipschitz.* For a, b ∈ S also a ⊔ b and a ⊓ b lie in S, so 2.2(h) applies on S with equality.
- *Extension.* L′ is complete (4.1), so g extends to a continuous f : L → L′ (`uniformContinuous_uniformly_extend` and `uniformly_extend_of_ind`, for the inclusion of S).
- *Monotonicity.* The set of pairs (x, y) with f(x ⊓ y) ≤ f(x) is closed in L × L (2.2(e), 1.1(c), `isClosed_le`). It contains S × S, which is dense (`DenseRange.induction_on₂`). So x ≤ y gives f(x) = f(y ⊓ x) ≤ f(y).
- *Values.* val′∘f = val is a closed condition (2.2(f), `isClosed_eq`) that holds on S.
- *Top.* val′(f(⊤)) = val(⊤) ≥ val′(⊤), so f(⊤) = ⊤ by 6.1(a).
- *Uniqueness.* 6.1(c).
- *The reverse inequality.* For a ∈ S, val(a) = val′(g(a)) ≤ val′(⊤). As val is continuous and S is dense, val(⊤) ≤ val′(⊤).

*Needs:* 1.1, 2.2, 3.1, 4.1, 6.1; ContinuousRankLatticesAndFiltrations §1.1; Mathlib `Sublattice`, `Dense`, `uniformContinuous_uniformly_extend`, `uniformly_extend_of_ind`, `DenseRange.induction_on₂`, `isClosed_le`, `isClosed_eq`.

**Checks.**

- *Reflection.* Let L = L′ be the measure algebra of Lebesgue measure on [0, 1], and S the classes of finite unions of intervals. S is a sublattice containing ⊥ and ⊤, and it is dense by the regularity of Lebesgue measure. The map g([A]) = [1 − A] is monotone and val-preserving on S. Its extension is [A] ↦ [1 − A] on all classes.
- *The total-rank hypothesis is needed.* S = [0, 1) is a dense sublattice of [0, 1]. Its inclusion g into [0, 2], with val the identity on both, is monotone and val-preserving on S. Its continuous extension sends 1 to 1 ≠ 2. No val-preserving map [0, 1] → [0, 2] exists, as val′(⊤) = 2 ≠ 1.
- *Density is needed for uniqueness.* In the subspaces of K², S = {0, K²} is a sublattice that is not dense; let g be its inclusion. The identity and the map sending every line to ℓ₁ are two val-preserving maps that extend g.

(LSABC26, Lib/ValuedLattice/Closure.lean, MetricLatticeHom.exists_extension_of_dense, for g monotone on all of L, and Lib/ValuedLattice/Basic.lean, DenseRange.exists_continuous_extension. The weaker hypothesis on g and the uniqueness are this roadmap's.)

### Examples

Maps from the subspaces of 𝔽₂² that keep val but neither ⊔ nor ⊓. Two-element chains with equal and unequal total ranks. The reflection of the measure algebra of Lebesgue measure on [0, 1], extended from finite unions of intervals.

### Dependencies

6.1 uses 2.2, 3.1 and 5.3, and ContinuousRankLatticesAndFiltrations §1.1. 6.2 uses 1.1, 2.2, 3.1, 4.1 and 6.1, and ContinuousRankLatticesAndFiltrations §1.1.

## Layer 7: Outer parts over subsets of the line

### 7.1 Outer parts

Let L be a continuous rank lattice with its complete-lattice structure, and e any map that assigns to each pair of reals (u, v) an element e(u, v) of L; think of e(u, v) as attached to the interval [u, v]. For U ⊆ ℝ, call b ∈ L admissible for U if every x ∈ U has an ε > 0 with e(x − δ, x + δ) ≤ b for all 0 < δ < ε. The outer part P_e(U) is the meet of the elements admissible for U. Lean: `intervalOuterPart`, and `IsContinuousRankLattice.intervalOuterPart_union` for (d).

- (a) P_e is increasing for inclusion, and P_e(∅) = ⊥.
- (b) For a point, P_e({x}) = ⨅_(ε>0) ⨆_(0<δ<ε) e(x − δ, x + δ).
- (c) Let y, w ∈ L with y ≤ b ⊔ w for every b admissible for U. Then y ≤ P_e(U) ⊔ w.
- (d) P_e(U ∪ V) = P_e(U) ⊔ P_e(V) for all U, V ⊆ ℝ.

Route:

- (a) An element admissible for V ⊇ U is admissible for U, and every element is admissible for ∅.
- (b) Put c_ε = ⨆_(0<δ<ε) e(x − δ, x + δ). Then b is admissible for {x} exactly when b ≥ c_ε for some ε > 0. So the meet of the admissible elements is the meet of the c_ε.
- (c) The admissible elements form a set A that contains ⊤ and is closed under ⊓ (take the smaller ε), so A is nonempty and codirected, and P_e(U) is its meet. By the codirected distributive law of ContinuousRankLatticesAndFiltrations §1.3, part (d), applied to A indexed by itself, P_e(U) ⊔ w is the meet of the b ⊔ w for b ∈ A, and y lies below each of them.
- (d) P_e(U) ⊔ P_e(V) ≤ P_e(U ∪ V) by (a). Conversely, by (c) for U with w = P_e(V), it suffices that P_e(U ∪ V) ≤ b ⊔ P_e(V) for every b admissible for U. By (c) for V with w = b, it suffices that P_e(U ∪ V) ≤ b ⊔ c for every c admissible for V. This holds, as b ⊔ c is admissible for U ∪ V.

*Needs:* ContinuousRankLatticesAndFiltrations §§1.1 and 1.3; Mathlib `nhdsWithin`, `Filter.Eventually`.

**Checks.**

- *Finite lattices.* If L is finite, the c_ε of (b) are eventually constant, equal to some g(x). Then b is admissible for U exactly when g(x) ≤ b for every x ∈ U. So P_e(U) = ⨆_(x∈U) g(x), and (d) is clear.
- *The Lebesgue example.* Let L be the measure algebra of Lebesgue measure on [0, 1], and e(u, v) the class of [u, v] ∩ [0, 1].
  - The elements admissible for U are the classes that contain O ∩ [0, 1] for some open O ⊇ U.
  - P_e(U) is the class of a G_δ set H ⊇ U ∩ [0, 1] with λ(H) = λ(U ∩ [0, 1]).
- *The outer part need not be admissible.* In the Lebesgue example P_e(ℚ) = ⊥, as λ(ℚ) = 0. But ⊥ is not admissible for ℚ, since e(q − δ, q + δ) ≠ ⊥ for q ∈ ℚ ∩ [0, 1]. So P_e(U) is not the least admissible element.
- *Infinite unions.* In the Lebesgue example P_e({x}) = ⊥ for every x, by (b), while P_e([0, 1]) = ⊤. So (d) does not extend to infinite unions.

(LSABC26, Lib/ValuedLattice/OuterMeasure.lean: outerPart, outerPart_mono, le_outerPart_sup and outerPart_union. There the points are taken in U ∩ [0, 1], so its part over U is P_e(U ∩ [0, 1]).)

### 7.2 The bound by Lebesgue outer measure

Let L and e be as in 7.1, and assume:

- (M) e(u, v) ≤ e(u′, v′) whenever u′ ≤ u < v ≤ v′;
- (S) there are c ≥ 0 and lengths ℓ_k > 0 with ℓ_k → 0 such that val(e(u, v)) ≤ c·ℓ_k whenever u < v < u + ℓ_k.

Then val(P_e(U)) ≤ c·λ(U) in [0, ∞] for every U ⊆ ℝ. Lean: `IsContinuousRankLattice.val_intervalOuterPart_le`. For c = val(⊤), ℓ_k = 2^(−k), and U ∩ [0, 1] in place of U, this is the bound of LSABC26.

Route:

- *Degenerate cases.* If c = 0, then (S) and 3.1(a) make e(u, v) = ⊥ on short intervals. So every element is admissible and P_e(U) = ⊥. If λ(U) = ∞ there is nothing to prove. Otherwise it suffices to show val(P_e(U)) ≤ M·m for all reals M > c and m > λ(U).
- *Radii.* For x ∈ ℝ let R(x) be the set of r > 0 for which some r′ > r has val(e(x − r′, x + r′)) ≤ 2M·r. Here 2r = λ([x − r, x + r]) (`Real.volume_real_closedBall`). R(x) meets every (0, δ): choose k with ℓ_k < δ, then r < r′ with c·ℓ_k/M < 2r < 2r′ < ℓ_k, which is possible as c < M. Then val(e(x − r′, x + r′)) ≤ c·ℓ_k < 2M·r by (S).
- *Covering.* Besicovitch's covering theorem for λ on ℝ (`Besicovitch.exists_closedBall_covering_tsum_measure_le`, which needs no measurability of U) gives a countable T ⊆ U and radii r_x ∈ R(x) for x ∈ T. The intervals [x − r_x, x + r_x] cover U, and Σ_(x∈T) 2r_x ≤ m.
- *Bound.* Choose r′_x as in R(x), and let z = ⨆_(x∈T) e(x − r′_x, x + r′_x). By (M), z is admissible for U: if y ∈ U and abs(y − x) ≤ r_x, then [y − δ, y + δ] ⊆ [x − r′_x, x + r′_x] for δ < r′_x − r_x. So P_e(U) ≤ z. Every finite subsum of the val(e(x − r′_x, x + r′_x)) is at most Σ_x 2M·r_x ≤ M·m, so val(z) ≤ M·m by 4.3(a).

*Needs:* 3.1, 4.3, 7.1; Mathlib `MeasureTheory.volume`, `MeasureTheory.measure_eq_iInf`, `Real.volume_real_closedBall`, `Besicovitch.exists_closedBall_covering_tsum_measure_le`.

**Checks.**

- *Sharpness.* In the Lebesgue example of 7.1, (M) holds. Since val(e(u, v)) ≤ v − u, (S) holds with c = 1 and any lengths. The bound reads val(P_e(U)) ≤ λ(U). It is an equality for U ⊆ [0, 1], by 7.1, Checks; for U = [2, 3] the left side is 0 and the right side 1.
- *Monotonicity (M) is needed.* Let s(t) be the fractional part of 1/t, and in the same lattice let e(u, v) be the class of [s(v − u), s(v − u) + (v − u)] ∩ [0, 1] for u < v, and ⊥ otherwise.
  - (S) holds with c = 1.
  - For every ε > 0, the intervals [s(t), s(t) + t] with 0 < t < 2ε contain every point of (0, 1) in their interiors, so their join is ⊤.
  - Hence P_e({x}) = ⊤ by 7.1(b), while λ({x}) = 0.
- *Lengths tending to 0 are needed.* In [0, 1] with val the identity, let e be constantly ⊤. Then (M) holds, and val(e(u, v)) = 1 ≤ c·ℓ_k with c = 1 and ℓ_k = 1 for every k. But P_e({x}) = ⊤, and 1 > 0 = c·λ({x}).
- *Lattices with a gap.* Suppose every element other than ⊥ has val ≥ m₀ > 0, as in every finite lattice. Choose k with c·ℓ_k < m₀. Then e(u, v) = ⊥ whenever u < v < u + ℓ_k, every element is admissible, and P_e(U) = ⊥. So the bound says more only when L has elements of arbitrarily small positive val.

(LSABC26, Lib/ValuedLattice/OuterMeasure.lean, val_outerPart_le, with c = val(⊤), ℓ_k = 2^(−k) and U ∩ [0, 1] in place of U. The general rate and lengths and the reading in [0, ∞] are this roadmap's.)

### Examples

The measure algebra of Lebesgue measure on [0, 1] with the classes of intervals, where the bound is an equality on subsets of [0, 1]. Finite lattices, where outer parts are joins of germs. A non-monotone family whose outer parts of points are ⊤.

### Dependencies

7.1 uses ContinuousRankLatticesAndFiltrations §§1.1 and 1.3. 7.2 uses 3.1, 4.3 and 7.1, and Mathlib's Besicovitch covering theorem.

## Downstream consumers

The uses named here are those of the source development. In it, the square-integrable filtrations of a continuous rank lattice, ordered levelwise and ranked by their mean, carry a positive valuation without a greatest element (LSABC26, Lib/ValuedLattice/RealFiltration/Basic.lean), and their L² distance satisfies the sorting inequality of exponent 2 (LSABC26, Lib/ValuedLattice/RealFiltration/Metric.lean). A roadmap stating that lattice would use 1.1 and 1.2 with p = 2 and Layers 2 and 3 for the filtrations, and 4.2 for the underlying lattice, levelwise. 4.2 does not apply to the filtrations themselves: the rank distance of the mean need not be complete there, and over the measure algebra of Lebesgue measure on [0, 1] it is the L¹ distance of square-integrable random variables. The same development uses Layers 5–7 for lattices of subspaces of modules with a real rank and for subbundles.

## Scope and ownership

This roadmap owns:

- the sorting inequality of exponent p > 0 for lattices with a pseudometric, the completeness criterion through monotone Cauchy sequences, and, where the metric is complete, limits of sequences with summable steps as iterated joins and meets, the closedness of sets that contain the bounds of their sequences, and the convergence of increasing nets with an upper bound and of decreasing nets with a lower bound, with Mathlib's convergence classes;
- isotone valuations: the rules of relative rank, the rank pseudometric with its triangle relations, monotone maps and order duals, isometries from maps keeping val and ⊓ or ⊔, finite products and intervals, subadditivity and disjointness read off val, and the separation quotient as a metric lattice, with the descent of monotone maps to it;
- positive valuations and metric lattices without limit conditions: the characterisation through the metric, the injectivity and order reflection of maps keeping val and ⊓ or ⊔, finite products, and the modular law on an interval where a modular function is strictly increasing;
- the equivalence of real-valued lattices with metric lattices whose metric is complete, the convergence of monotone nets, Mathlib's convergence classes for these lattices, and the val of joins of arbitrary families;
- closed sets in preordered spaces with the convergence classes, closed sets closed under ⊔ or ⊓ and the characterisation of the classes by finite joins and meets, closed sets closed under ⊔ and ⊓ as the sets that contain the bounds of their sequences, minimal and maximal elements of closed sets, closures of sets closed under ⊔ or ⊓ and identities between lattice terms on closures in topological lattices, and closed sublattices of continuous rank lattices;
- val-preserving maps and their extension from dense sublattices;
- outer parts of interval families over subsets of ℝ, their union law, and their bound by Lebesgue outer measure.

Stated by ContinuousRankLatticesAndFiltrations and used here, not restated:

- ContinuousRankLatticesAndFiltrations §1.1: real-valued and continuous rank lattices, rd and rel, and, for those lattices, modularity, the facts on rel and the bounds 0 ≤ val ≤ val(⊤). Above, 2.1(b), 2.3(a), 3.1(b) and 3.2 state them for isotone and positive valuations.
- ContinuousRankLatticesAndFiltrations §1.2: for real-valued lattices, the triangle inequality of rel, the metric, the Lipschitz bound for val and the joint Lipschitz inequality. Above, 2.1, 2.2 and 3.1 state them in general.
- ContinuousRankLatticesAndFiltrations §1.3: directed joins and their values, used in 4.3, whose net form is 4.2; completeness of the rank distance, one direction of 4.1; the complete-lattice structure, used in 4.3, 5.3 and 7.1, and its distributive law for codirected families, used in 7.1(c); intervals, the case S = [b, a] of 5.3, whose form for isotone valuations on any lattice is 2.2(l).
- ContinuousRankLatticesAndFiltrations §1.4: the classical continuous rank lattices, used here in Checks only.

Related statements elsewhere:

- This roadmap owns the class of val-preserving maps and the facts of 6.1 and 6.2, among them f(⊥) = ⊥, derived in 6.1(a) from 3.1(a), and the bound for rank distances, derived in 6.1(b) from 2.2(h). ContinuousRankLatticesAndFiltrations §3.4 uses the same maps as one case of its maps of controlled rank, acting on square-integrable filtrations, and notes f(⊥) = ⊥ for them; it neither names the class nor states further facts about it, and the class and its facts are stated here.
- Square-integrable filtrations, their distance, completeness, convolution and integrated degrees belong to ContinuousRankLatticesAndFiltrations, Layers 3–8.
- VonNeumannAlgebras V5.LatticeFinite owns the modularity of the projection lattice of a finite von Neumann algebra, from a centre-valued trace; 3.2 is the same computation, for values in any preordered set with a right-cancellative addition.
- Spectral measures and projection-valued measures are not treated. The outer part of 7.1 imitates a spectral subspace, but no operator enters.

Mathlib supplies modular and topological lattices, order-closed topologies, the monotone convergence classes, Zorn's lemma, the extension of uniformly continuous maps, separation quotients, Lebesgue measure and Besicovitch's covering theorem. Tau Ceti supplies the lattice operations on separation quotients, the modularity of a lattice with a strictly increasing modular function, which is the case of 3.2 on all of L, the sets of finite measure of a measure, used in Checks, and the submodularity predicate, used in a remark.

## Exact supplier contracts

### From Mathlib

- `Order/ModularLattice.lean`: `IsModularLattice`; `Algebra/Group/Semigroup.lean`: `IsRightCancelAdd`; used in 3.2.
- `Topology/Order/Lattice.lean`: `TopologicalLattice`, used in 1.1, 2.2, 3.3 and 5.4, and `ContinuousSup`, `ContinuousInf`, `Continuous.inf`, used in 5.4.
- `Topology/Order/OrderClosed.lean`: `OrderClosedTopology`, `isClosed_le`, used in 1.1 and 6.2.
- `Topology/Order/MonotoneConvergence.lean`: `SupConvergenceClass`, `InfConvergenceClass`, `isLUB_of_tendsto_atTop`, used in 1.2, 1.3, 4.1, 4.2, 5.1 and 5.2, `isGLB_of_tendsto_atTop` and `OrderDual.infConvergenceClass`, used in 1.3, and `tendsto_finsetSup_iSup`, `tendsto_finsetInf_iInf`, used in 5.1; `LinearOrder.supConvergenceClass`, `LinearOrder.infConvergenceClass`, used in 5.1, and `Pi.supConvergenceClass`, `Pi.infConvergenceClass`, used in the Checks of 5.1; `Order/Filter/AtTopBot/Basic.lean`: `Filter.atTop_neBot_iff`, used in 1.3 and 5.1; `Order/Directed.lean`: `IsDirectedOrder`, the index preorders of the nets of 1.3 and 4.2; `Topology/UniformSpace/Cauchy.lean`: `cauchySeq_tendsto_of_complete`, for any preorder as index, used in 1.3, 2.2 and 4.2.
- `Order/Zorn.lean`: `zorn_ge_nonempty₀`, `zorn_le_nonempty₀`; `Order/Defs/Unbundled.lean`: `Minimal`, `Maximal`; used in 5.2.
- `Order/SupClosed.lean`: `SupClosed`, `InfClosed`, used in 5.1 and 5.4; `supClosure`, `supClosure_min`, `SupClosed.directedOn`, `isLUB_supClosure`, used in 5.1; `latticeClosure`, used in 5.3 and 5.4; `latticeClosure_min`, used in 5.4.
- `Order/DirSupClosed.lean`: `DirSupClosed`; `Order/CompleteSublattice.lean`: `CompleteSublattice`; used in 5.1.
- `Order/Sublattice.lean`: `Sublattice`, used in 5.3 and 6.2.
- `Topology/Constructions/SumProd.lean`: `map_mem_closure₂`; `Topology/NhdsWithin.lean`: `closure_pi_set`; `Topology/Constructions.lean`: `continuous_apply`; used in 5.4.
- `Topology/Separation/Hausdorff.lean`: `isClosed_eq`, `Continuous.ext_on`, used in 1.1, 6.1 and 6.2; `T2Space`, `Set.EqOn.closure`, used in 5.4.
- `Topology/Order/IsLUB.lean`: `IsLUB.mem_of_isClosed`; `Topology/Order/Monotone.lean`: `IsClosed.sInf_mem`; the cases of 5.1 for linear orders, named there.
- `Algebra/Order/BigOperators/Group/Finset.lean`: `Finset.apply_sup_le_sum`, the finite form of a bound f(a ⊔ b) ≤ f(a) + f(b) for f with f(⊥) = 0, used in 2.3.
- `Topology/Neighborhoods.lean`: `IsClosed.mem_of_tendsto`, used in 5.1.
- `Topology/MetricSpace/Isometry.lean`: `Isometry`, `Isometry.of_dist_eq`, used in 2.2.
- `Order/Lattice.lean`: `Pi.instLattice`; `Order/LatticeIntervals.lean`: `Set.Icc.lattice`; `Topology/Algebra/MetricSpace/Lipschitz.lean`: `LipschitzWith.cauchySeq_comp`; `Topology/Algebra/Monoid.lean`: `tendsto_finsetSum`, the additive form of `tendsto_finsetProd`; `Topology/MetricSpace/Cauchy.lean`: `Metric.complete_of_cauchySeq_tendsto`; `Topology/MetricSpace/Pseudo/Pi.lean`: `pseudoMetricSpacePi`, `dist_pi_def`; `Analysis/Normed/Lp/PiLp.lean`: `PiLp`, `PiLp.dist_eq_sum`; used in 2.2.
- `Order/Disjoint.lean`: `Disjoint`, `disjoint_iff`, `IsCompl`, used in 2.3.
- `Topology/Algebra/InfiniteSum/NatInt.lean`: `tendsto_sum_nat_add`, the additive form of `tendsto_prod_nat_add`, and `Summable.tendsto_atTop_zero`, the additive form of `Multipliable.tendsto_atTop_one`; `Topology/Algebra/InfiniteSum/Real.lean`: `cauchySeq_of_dist_le_of_summable`, `dist_le_tsum_of_dist_le_of_tendsto₀`; `Topology/MetricSpace/Pseudo/Defs.lean`: `Metric.mem_closure_iff`; `Topology/Closure.lean`: `isClosed_of_closure_subset`; `Topology/MetricSpace/Pseudo/Basic.lean`: `Metric.cauchy_iff`; `Order/Bounds/Basic.lean`: `IsLUB.unique`; used in 1.3.
- `Topology/EMetricSpace/Lipschitz.lean`: `LipschitzWith.uncurry`; `Analysis/SpecialFunctions/Pow/Real.lean`: `Real.zero_rpow`, `Real.rpow_le_rpow_iff`, also used in 1.3; `Topology/MetricSpace/Pseudo/Defs.lean`: `dist_triangle`; used in 1.1.
- `Topology/MetricSpace/Cauchy.lean`: `Metric.complete_of_convergent_controlled_sequences`; `Analysis/SpecificLimits/Basic.lean`: `cauchySeq_of_le_geometric_two`, `dist_le_of_le_geometric_two_of_tendsto₀`; used in 1.2.
- `Topology/UniformSpace/UniformEmbedding.lean`: `uniformContinuous_uniformly_extend`, `uniformly_extend_of_ind`, `IsClosed.completeSpace_coe`, `SeparationQuotient.completeSpace_iff`; `Topology/DenseEmbedding.lean`: `DenseRange.induction_on₂`; used in 3.3, 5.3 and 6.2.
- `Topology/Defs/Filter.lean`: `SeparationQuotient`; `Topology/Inseparable.lean`: `SeparationQuotient.lift`, `SeparationQuotient.lift₂`, `SeparationQuotient.surjective_mk`; `Topology/MetricSpace/Basic.lean`: `SeparationQuotient.instMetricSpace`, `SeparationQuotient.dist_mk`; used in 3.3.
- `MeasureTheory/Measure/MeasureSpaceDef.lean`: `MeasureTheory.measure_eq_iInf`; `MeasureTheory/Measure/Lebesgue/Basic.lean`: `Real.volume_real_closedBall`; `MeasureTheory/Covering/Besicovitch.lean`: `Besicovitch.exists_closedBall_covering_tsum_measure_le`, stated for an s-finite outer regular measure on a space with the Besicovitch covering property, which Lebesgue measure on ℝ is; `MeasureTheory/Covering/BesicovitchVectorSpace.lean`: `Besicovitch.instHasBesicovitchCovering`, the Besicovitch covering property of every finite-dimensional real normed space, ℝ among them; used in 7.2.
- `PseudoMetricSpace`, `MetricSpace`, `CompleteSpace`, `LipschitzWith`, `OrderDual`, `StrictMono`, `CompleteLattice`, `Dense`, `nhdsWithin`, `Filter.Eventually`, `Finset.sup`, `Finset.inf`, `MeasureTheory.volume`.

### From Tau Ceti

- `TauCeti/Topology/Algebra/SeparationQuotient/Lattice.lean`: `SeparationQuotient.instLattice` (the lattice on the separation quotient of a topological lattice), `SeparationQuotient.mk_sup`, `SeparationQuotient.mk_inf`, `SeparationQuotient.monotone_mk`, used in 3.3.
- `TauCeti/MeasureTheory/Measure/FiniteMeasuredSets.lean`: `TauCeti.FiniteMeasuredSets`, `TauCeti.FiniteMeasuredSets.dist_def`, used in the Checks of 2.2, 2.3 and 3.3.
- `TauCeti/Order/Lattice/Submodular.lean`: `TauCeti.IsSubmodular`, used in a remark of 2.1.
- `TauCeti/Order/ModularLattice/Grade.lean`: `StrictMono.isModularLattice`, the case of 3.2 for strict increase on all of L, with values in a preordered set with a right-cancellative addition.

### From TauCetiRoadmap.ContinuousRankLatticesAndFiltrations

- §1.1: the definitions of real-valued and continuous rank lattices, of rd and of rel, used in the Conventions and in 4.1, 5.3, 6.1, 6.2 and 7.1. Assumed: conditions (i)–(iv) as stated there, and val(⊥) = 0 for a continuous rank lattice.
- §1.3: part (b), a nonempty directed set with val bounded above has a least upper bound whose value is the supremum, used in 4.3; part (c), completeness of the rank distance of a real-valued lattice, used in 4.1; part (d), the complete-lattice structure of a continuous rank lattice with its given order, ⊔, ⊓, ⊥ and ⊤, used in 4.3, 5.3 and 7.1, and the law b ⊔ ⨅_i a_i = ⨅_i (b ⊔ a_i) for every codirected family (a_i), used in 7.1(c).
- §1.4, part (b): the measure algebra of a measure as a real-valued lattice, and of a finite measure as a continuous rank lattice, used in Checks only.
- The companion Lean file restates the definitions of §1.1 and of the rank distance with identical bodies, as `IsRealValuedLattice`, `IsContinuousRankLattice` and `rankDist`.

## References

- [LSABC26] L. Sernau (repository owner), with Claude; proof credited to L. Alpöge et al., with Claude. *abc-lean: abc, Riemann, Vojta and related theorems, in Lean 4*, a rewriting of the Lean proofs of the release of Alpöge et al., GitHub repository lsernau/abc-lean, commit 6b1a33c, 2026; machine-written and unrefereed. Files src/Lib/ValuedLattice/Basic.lean, Closure.lean and OuterMeasure.lean, with RealFiltration/Basic.lean and RealFiltration/Metric.lean named under the downstream consumers. Locators only.
- [Loc10] A. Lochmann, *Irreducible elements in metric lattices*, arXiv 1005.5155v1, 2010. Definition 3 and Lemma 4; classical comparison for Layers 2 and 3.
