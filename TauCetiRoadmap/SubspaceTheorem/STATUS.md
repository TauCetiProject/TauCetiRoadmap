<!--tauceti-status:v1 {"roadmap":"SubspaceTheorem","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92","ts":"2026-12-24T05:43:48Z"}-->
<!--tauceti-coverage:v1 {"layers":[{"id":"Layer 0","state":"done"},{"id":"Layer 1","remaining":"Wirsing's first two inequalities; the A-, S-, T- and Koksma classes, isANumber_iff, the class comparison and Mahler's theorem of 1.3","state":"partial"},{"id":"Layer 2","remaining":"the exponential-moment estimate of 2.1 for a general weight","state":"partial"},{"id":"Layer 3","remaining":"the projective line 3.4, Mahler's (p/q)^k 3.5, 3.6's count of large solutions and interval form, and moving targets 3.7","state":"partial"},{"id":"Layer 4","state":"done"},{"id":"Layer 5","state":"done"},{"id":"Layer 6","remaining":"the interval form of 6.1 with explicit counts, the consistency check 6.6 (needs 3.4), and the Subspace Theorem on a subspace 6.7","state":"partial"},{"id":"Layer 7","state":"untouched"},{"id":"Layer 8","remaining":"the induction completing 8.2, 8.4's S-integral forms over K, and 8.5-8.8; 8.1 and 8.3 are proved","state":"partial"},{"id":"Layer 9","state":"untouched"}],"readme_sha":"302150c8997a14e72b951105f36408bffe97cb22d9e0b18d5116881b2e1689aa","roadmap":"SubspaceTheorem","to_sha":"f55e3bd6b47cc7c07822fbe7aeca57efcf54ec92"}-->
# Status: SubspaceTheorem

This file documents the status of the SubspaceTheorem roadmap up until `f55e3bd` (2026-12-24T05:43:48Z). There may have been subsequent updates.

It is generated, and its prose is not security-validated; see
https://github.com/TauCetiProject/TauCetiProgress for what that means.

## Where this roadmap stands

**At a glance.** Both summits have landed. Roth's theorem over a number field has the forms applications quote, and the Subspace Theorem has its parametric, algebraic-coefficient, affine and general-position forms. Layers 0, 4 and 5 are done. Layers 1–3, 6 and 8 are partial: Layer 8 now has the two-variable unit equation and the decomposable form equations of 8.3. Layers 7 and 9 have not begun.

### Named results

- **The Subspace Theorem with algebraic coefficients**: take forms with coefficients in a finite extension that are independent at each chosen place. The nonzero `x : ι → K` with `approxProd ≤ H(x)^(−card ι − ε)` then lie in finitely many proper subspaces. This is Bombieri–Gubler's Theorem 7.2.2 ([`exists_finset_submodule_of_approxProd_le_extension`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/Subspace/Theorem.html#TauCeti.NumberField.exists_finset_submodule_of_approxProd_le_extension)).
- **The parametric Subspace Theorem**: for exponents of negative weight, finitely many proper subspaces contain every approximation domain from some level on ([`exists_finset_submodule_forall_approxDomain_subset`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/Subspace/Parametric.html#TauCeti.NumberField.exists_finset_submodule_forall_approxDomain_subset)).
- **Roth's theorem over a number field**: for targets in a finite extension at finitely many places of `K`, only finitely many `β ∈ K` have a product of truncated local distances at most `H(β)^(−κ)`. This is Theorem 6.4.1 ([`NumberField.finite_setOf_prod_min_one_le`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/Roth/NumberField.html#NumberField.finite_setOf_prod_min_one_le)). [Ridout's theorem](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/Roth/Ridout.html#IsAlgebraic.finite_setOf_ridout) is among its consequences.
- **The two-variable `S`-unit equation** (Siegel, Mahler, Lang): for nonzero `a` and `b`, only finitely many pairs of `S`-units satisfy `a x + b y = 1` ([`finite_setOf_unit_add_unit_eq_one`](https://taucetiproject.org/docs/TauCeti/NumberTheory/UnitEquation/TwoVariables.html#TauCeti.NumberField.finite_setOf_unit_add_unit_eq_one)).
- **Decomposable form equations** (Győry–Papp): for a triangularly connected family of linear forms with no common zero, `c ∏ l_j^(e_j) = m` has only finitely many `S`-integral solutions ([`finite_setOf_mul_prod_eq`](https://taucetiproject.org/docs/TauCeti/NumberTheory/UnitEquation/DecomposableForm.html#TauCeti.NumberField.finite_setOf_mul_prod_eq)).

### Notable definitions and infrastructure

- **Approximation domains** ([`approxDomain`](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/Subspace/ApproximationDomain.html#TauCeti.NumberField.approxDomain)): a full `𝓞 K`-lattice meeting a compact convex body that is balanced over every completion. With Minkowski's second theorem over `K` and Evertse's lemma, they carried the parametric theorem.
- **General position of linear forms** ([`Module.Dual.IsGeneralPosition`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Dual/GeneralPosition.html#Module.Dual.IsGeneralPosition)): every subfamily of at most `card ι` forms is independent. It is the hypothesis of Vojta's form of the Subspace Theorem, which is how unit equations enter.
- **Triangular connectedness** ([`Module.Dual.IsTriangularlyConnected`](https://taucetiproject.org/docs/TauCeti/LinearAlgebra/Dual/TriangularlyConnected.html#Module.Dual.IsTriangularlyConnected)): any two forms are joined by a chain of triangles, so that the ratios of the forms along the chain solve two-variable unit equations. Thue–Mahler over a number field (8.4) needs it.

### Roadmap coverage

**Layers 0, 4 and 5 are done.**

**Layer 3** has 3.1, 3.2 and all of 3.3, and from 3.6 the gap principle and the window count. It lacks:
- the projective line (3.4);
- Mahler's `(p/q)^k` (3.5);
- 3.6's count of large solutions and its interval form;
- moving targets (3.7).

**Layer 6** has 6.2–6.5 and the parametric theorem of 6.1. It lacks 6.1's interval form with explicit counts, the consistency check 6.6 and the theorem on a subspace (6.7).

**Layer 2** lacks only the exponential-moment estimate of 2.1 for a general weight.

**Layer 1** has Wirsing's [third inequality](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/Wirsing.html#TauCeti.div_le_algebraicApproximationExponent) but not his first two. Of 1.3 it has only U-numbers and the fact that [Liouville numbers are U-numbers](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/Mahler/Classification.html#Liouville.isUNumber).

**Layer 8** has 8.1 and 8.3, and much of the route to 8.2 but not 8.2's theorem. For 8.4, the tree has Mahler's Thue–Mahler theorem [over `ℤ` for squarefree forms](https://taucetiproject.org/docs/TauCeti/NumberTheory/UnitEquation/Thue/Mahler.html#MvPolynomial.finite_thueMahler) and a number-field version for coprime pairs that its documentation says assumes finiteness for unit equations. The `S`-integral statements over `K` and 8.5–8.8 are missing.

**Layers 7 and 9** are untouched.

## The frontier

- **Thue and Thue–Mahler over a number field (8.4)**: 8.3 is now proved. What remains is the passage to the splitting field and to the primes above `S`, and the observation that three non-proportional binary linear factors are triangularly connected. 8.5 follows once this passage is in place.
- **The unit equation in `n` variables (8.2)**: all the pieces are in, including the [coordinate-value step](https://taucetiproject.org/docs/TauCeti/NumberTheory/UnitEquation/CoordinateValues.html#TauCeti.exists_finite_forall_exists_mul_mem_of_finite_restrict) of Corollary 7.4.3, which still assumes finiteness for the smaller equations. The strong induction on the number of variables that discharges this assumption remains. 8.6 waits on it.
- **The interval form of 6.1, and 6.7**: the recovery of approximation domains from [finitely many wedge systems](https://taucetiproject.org/docs/TauCeti/NumberTheory/DiophantineApproximation/Subspace/Wedge/Grid.html#TauCeti.NumberField.exists_finset_forall_approxSpan_eq_bot_or_le_recoverSpan) is in, but the explicit counts are not, and Layer 9 consumes them. 6.7 needs no new prerequisite.
- **Roth's theorem on the projective line and Mahler's `(p/q)^k` (3.4, 3.5)**: both rest on 3.3, which is proved, and on the [local approximation factor](https://taucetiproject.org/docs/TauCeti/Analysis/AbsoluteValue/OnePoint.html#AbsoluteValue.onePointApprox) at a point of the projective line. 3.4 also unblocks 6.6.
- **Mahler's and Koksma's classifications (1.3)**: the A-, S- and T-classes and Koksma's starred classes are still to be defined. `isANumber_iff` and Mahler's theorem on algebraically dependent numbers are also missing.
