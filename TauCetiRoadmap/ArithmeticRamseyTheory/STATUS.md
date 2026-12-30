<!--tauceti-status:v1 {"roadmap":"ArithmeticRamseyTheory","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb","ts":"2026-12-29T02:57:00Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 1","state":"done"},{"id":"Layer 2","state":"done"},{"id":"Layer 3","state":"done"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","remaining":"Rado's consistency theorem (fromBlocks, blockDiagonal') and the colour class solving every partition regular system (5.5)","state":"partial"}],"readme_sha":"6e4b4ca2f9d8086c5653bfe2d2980dd3dc6657e441e120ba4de72f63e1241680","roadmap":"ArithmeticRamseyTheory","to_sha":"58c8fb57844d6e72b242340b412a83c4f991e3bb"}-->
# Status: ArithmeticRamseyTheory

This file documents the status of the ArithmeticRamseyTheory roadmap up until `58c8fb5` (2026-12-29T02:57:00Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Four headline theorems are proved: Deuber's theorem, Folkman's theorem, the finite unions theorem and Rado's theorem, together with the single-equation criterion. Layers 1 to 4 are done. Layer 5 is done except for Rado's consistency theorem and its corollary, a colour class that solves every partition regular system.

### Named results

- **Rado's theorem** — a rational system `Ax = 0` has a monochromatic positive solution under every finite colouring exactly when the columns of `A` satisfy the columns condition ([`Matrix.isPartitionRegular_iff_columnsCondition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Rado/Sufficiency.html#Matrix.isPartitionRegular_iff_columnsCondition)). Sufficiency comes with a bound by an `(m, p, c)` number ([`exists_mono_solution_le`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Rado/Sufficiency.html#Matrix.ColumnsCondition.exists_mono_solution_le)). Necessity takes the strong form, using last-digit colourings for infinitely many primes ([`columnsCondition_of_frequently_lastDigit`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Rado/LastDigit.html#Matrix.columnsCondition_of_frequently_lastDigit)).
- **Rado's theorem for one equation** — `a₁x₁ + ⋯ + aₙxₙ = 0` with nonzero coefficients is partition regular exactly when some nonempty set of the `aᵢ` sums to zero ([`Matrix.isPartitionRegular_single_iff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Rado/SingleEquation.html#Matrix.isPartitionRegular_single_iff)).
- **Folkman's theorem** — every finite colouring has `m` superincreasing positive integers whose `2ᵐ − 1` subset sums are distinct and of one colour, with total at most the `(m, 1, 1)` number ([`exists_superincreasing_finsetSum_mono`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Folkman.html#TauCeti.exists_superincreasing_finsetSum_mono)). The min-colour form and the product form through powers of `2` are also proved.
- **The finite unions theorem and products of ordered blocks** — every colouring of the subsets of a large enough `Fin n` has `m` ordered blocks whose nonempty unions all share a colour ([`exists_isFinUnionsBound`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/FiniteUnions.html#TauCeti.exists_isFinUnionsBound)). Hence, for a sequence in any monoid, the products of suitable ordered blocks have all their ordered subproducts in one colour ([`exists_orderedProd_blocks_mono`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/FiniteUnions.html#TauCeti.exists_orderedProd_blocks_mono)).
- **Deuber's theorem** — for `c ≥ 1`, every finite colouring of the positive integers has a monochromatic `(m, p, c)`-set ([`exists_mono_mpcSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Deuber.html#TauCeti.exists_mono_mpcSet)). Its bound is recursive in van der Waerden numbers. Brauer's theorem is the `(2, k, 1)` case ([`exists_mono_ap_and_diff`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Deuber.html#TauCeti.exists_mono_ap_and_diff)).

### Notable definitions and infrastructure

- **`(m, p, c)`-sets** ([`mpcSet`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/MPCSet.html#TauCeti.mpcSet)) — these are the common source of Layers 3 to 5. Every nonempty subset sum of the generators lies in one row, which gives Folkman's theorem. Every system satisfying the columns condition has a solution inside every such set, which gives sufficiency in Rado's theorem.
- **The columns condition** ([`Matrix.ColumnsCondition`](https://taucetiproject.org/docs/TauCeti/Combinatorics/Ramsey/Rado/Basic.html#Matrix.ColumnsCondition)) — it is invariant under invertible row operations, column permutations and deleting zero rows, and it can be witnessed with at most `#κ` blocks. This makes partition regularity a finite check on the matrix.
- **Ordered products** ([`orderedProd`](https://taucetiproject.org/docs/TauCeti/Algebra/BigOperators/Finset/OrderedProd.html#TauCeti.orderedProd)) — this is the product over a finite set of indices taken in increasing order, with its additive twin. Its splitting over unions of ordered blocks carries the finite unions theorem into non-commutative monoids.

### Roadmap coverage

Layers 1 (simultaneous and ordered Ramsey), 2 (Hales–Jewett and van der Waerden numbers) and 3 (Deuber and Brauer) are done.

Layer 2 now also has invariance under `Nat.card κ`, monotonicity in the length and the colour type, the Hales–Jewett values for one and two letters, and `vdWNumber 3 (Fin 2) = 9`.

Layer 4 is done, items 4.1 to 4.4. The one Check not in the tree index is the exhaustive-search value `folkmanNumber 2 (Fin 2) = 9`.

Layer 5 is partial. Items 5.1 to 5.4 are done, including their Checks. Item 5.5 has not started: a search for `fromBlocks`, `blockDiagonal'` and a colour class solving every partition regular system found nothing.

## The frontier

- **Rado's consistency theorem (5.5, first part)** — prove that `Matrix.fromBlocks A 0 0 B` is partition regular when `A` and `B` are, and likewise for `Matrix.blockDiagonal'` of finitely many matrices. With Rado's theorem proved, this reduces to merging the two block partitions of the columns, and every prerequisite is in place.
- **One colour class for all partition regular systems (5.5, second part)** — show that for every finite colouring some colour solves every partition regular `A : Matrix (Fin k) (Fin n) ℚ`. This follows from the first part by taking the block diagonal of hypothetical counterexamples, one for each colour.
- **Computed Folkman value** — the Check `folkmanNumber 2 (Fin 2) = 9`, by exhaustive search. Only the one-colour value `3` and the case `m = 1` are present.
