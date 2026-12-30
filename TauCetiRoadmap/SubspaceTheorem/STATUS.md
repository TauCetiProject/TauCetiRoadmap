<!--tauceti-status:v1 {"roadmap":"SubspaceTheorem","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c","ts":"2026-12-28T10:20:19Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"Wirsing's first two inequalities; the A-, S-, T- and Koksma classes, isANumber_iff, the class comparison and Mahler's theorem of 1.3","state":"partial"},{"id":"Layer 2","remaining":"the exponential-moment estimate of 2.1 for a general weight","state":"partial"},{"id":"Layer 3","remaining":"the projective line 3.4, Mahler's (p/q)^k 3.5, 3.6's count of large solutions and interval form, and moving targets 3.7","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the interval form of 6.1 with explicit counts, the consistency check 6.6 (needs 3.4), and the Subspace Theorem on a subspace 6.7","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"8.4's S-integral Thue and Thue–Mahler over K, the hyperelliptic equation 8.5, the Corvaja–Zannier bound 8.6, and 8.7–8.8; 8.1–8.3 are proved","state":"partial"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"dd94ba43dca65a44c307f5fe5cccf36b61596a63f86cc4951688d95200987b99","roadmap":"SubspaceTheorem","to_sha":"aa5dd2c1ea44a2807f18a11e6cd3bf0d4290318c"}-->
# Status: SubspaceTheorem

This file documents the status of the SubspaceTheorem roadmap up until `aa5dd2c` (2026-12-28T10:20:19Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both summits have landed: Roth's theorem over a number field in the forms applications quote, and the Subspace Theorem in its parametric, algebraic-coefficient, affine and general-position forms. Layers 0, 4 and 5 are done. Layers 1–3, 6 and 8 are partial: Layer 8 now has the unit equation in any number of variables, which adds 8.2 to 8.1 and 8.3. Layers 7 and 9 have not begun.

### Named results

- **The Subspace Theorem with algebraic coefficients**: take forms with coefficients in a finite extension that are independent at each chosen place. The nonzero `x : ι → K` with `approxProd ≤ H(x)^(−card ι − ε)` then lie in finitely many proper subspaces. This is Bombieri–Gubler's Theorem 7.2.2 ([`exists_finset_submodule_of_approxProd_le_extension`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/Subspace/Theorem.html#TauCeti.NumberField.exists_finset_submodule_of_approxProd_le_extension)).
- **The parametric Subspace Theorem**: for exponents of negative weight, there are finitely many proper subspaces such that every approximation domain from some level on lies in one of them ([`exists_finset_submodule_forall_approxDomain_subset`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/Subspace/Parametric.html#TauCeti.NumberField.exists_finset_submodule_forall_approxDomain_subset)).
- **Roth's theorem over a number field**: take targets in a finite extension at finitely many places of `K`. Only finitely many `β ∈ K` have a product of truncated local distances at most `H(β)^(−κ)`. This is Theorem 6.4.1 ([`NumberField.finite_setOf_prod_min_one_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/Roth/NumberField.html#NumberField.finite_setOf_prod_min_one_le)). [Ridout's theorem](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/Roth/Ridout.html#IsAlgebraic.finite_setOf_ridout) follows from it.
- **The `S`-unit equation in several variables** (Evertse; van der Poorten–Schlickewei): only finitely many tuples of `S`-units satisfy `∑ a i * x i = 1` with no vanishing nonempty subsum ([`finite_setOf_sum_unit_eq_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/UnitEquation/SeveralVariables.html#TauCeti.NumberField.finite_setOf_sum_unit_eq_one)). The two-variable case of Siegel, Mahler and Lang [came first](https://taucetiproject.org/docs/TauCeti/NumberTheory/UnitEquation/TwoVariables.html#TauCeti.NumberField.finite_setOf_unit_add_unit_eq_one).
- **Decomposable form equations** (Győry–Papp): take a triangularly connected family of linear forms with no common zero. Then `c ∏ l_j^(e_j) = m` has only finitely many `S`-integral solutions ([`finite_setOf_mul_prod_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/UnitEquation/DecomposableForm.html#TauCeti.NumberField.finite_setOf_mul_prod_eq)).

### Notable definitions and infrastructure

- **Approximation domains** ([`approxDomain`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/Subspace/ApproximationDomain.html#TauCeti.NumberField.approxDomain)): a full `𝓞 K`-lattice meeting a compact convex body that is balanced over every completion. With Evertse's lemma, they carried the parametric theorem.
- **General position of linear forms** ([`Module.Dual.IsGeneralPosition`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Dual/GeneralPosition.html#Module.Dual.IsGeneralPosition)): every subfamily of at most `card ι` forms is independent. It is the hypothesis of Vojta's form, through which unit equations enter.
- **Triangular connectedness** ([`Module.Dual.IsTriangularlyConnected`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Dual/TriangularlyConnected.html#Module.Dual.IsTriangularlyConnected)): any two forms are joined by a chain of triangles, so ratios of forms along the chain solve two-variable unit equations. Thue–Mahler over a number field (8.4) needs it.

### Roadmap coverage

**Layers 0, 4 and 5 are done.**

**Layer 8** has 8.1–8.3, including both halves of Corollary 7.4.3 in 8.2. For 8.4, the tree has Mahler's Thue–Mahler theorem [over `ℤ` for squarefree forms](https://taucetiproject.org/docs/TauCeti/NumberTheory/UnitEquation/Thue/Mahler.html#MvPolynomial.finite_thueMahler) and a number-field version for coprime pairs. That version takes finiteness of unit equations as a hypothesis. The `S`-integral Thue and Thue–Mahler statements over `K` are missing, and so are the hyperelliptic equation (8.5), the Corvaja–Zannier bound (8.6) and 8.7–8.8.

**Layer 3** has 3.1–3.3, and from 3.6 the gap principle and the window count. It lacks:
- the projective line (3.4);
- Mahler's `(p/q)^k` (3.5);
- 3.6's count of large solutions and its interval form;
- moving targets (3.7).

**Layer 6** has 6.2–6.5 and the parametric theorem of 6.1. It lacks 6.1's interval form with explicit counts, the consistency check 6.6 and the theorem on a subspace (6.7).

**Layer 2** lacks only the exponential-moment estimate of 2.1 for a general weight.

**Layer 1** has Wirsing's [third inequality](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/Wirsing.html#TauCeti.div_le_algebraicApproximationExponent) but not his first two. Of 1.3 it has only U-numbers and the fact that [Liouville numbers are U-numbers](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/Mahler/Classification.html#Liouville.isUNumber).

**Layers 7 and 9** are untouched.

## The frontier

- **Thue and Thue–Mahler over a number field (8.4)**: what remains is the passage to the splitting field and to the primes above `S`, and the observation that three non-proportional binary linear factors are triangularly connected. 8.5 follows once this passage is in place.
- **The Corvaja–Zannier gcd bound (8.6)**: both of its inputs are proved, the affine Subspace Theorem and the finitely-many-ratios corollary of 8.2. What remains is the argument and its two corollaries on `(ab + 1)(ac + 1)` and on `gcd(aⁿ − 1, bⁿ − 1)`.
- **The interval form of 6.1, and 6.7**: approximation domains are already [recovered from finitely many wedge systems](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/Subspace/Wedge/Grid.html#TauCeti.NumberField.exists_finset_forall_approxSpan_eq_bot_or_le_recoverSpan), but the explicit counts are missing; Layer 9 needs them. 6.7 has no missing prerequisite.
- **Roth's theorem on the projective line and Mahler's `(p/q)^k` (3.4, 3.5)**: both rest on 3.3, which is proved, and on the [local approximation factor](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/OnePoint.html#AbsoluteValue.onePointApprox) at a point of the projective line. 3.4 also unblocks 6.6.
- **Mahler's and Koksma's classifications (1.3)**: the A-, S- and T-classes and Koksma's starred classes are still to be defined. `isANumber_iff` and Mahler's theorem on algebraically dependent numbers are also missing.
